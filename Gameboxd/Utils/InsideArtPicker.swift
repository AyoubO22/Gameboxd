//
//  InsideArtPicker.swift
//  Gameboxd
//
//  Picks the picture printed inside the case: a real scene with a character, cropped
//  to the cover's portrait shape around what matters, never a logo or a banner.
//

import Vision
import ImageIO

nonisolated enum InsideArtPicker {
    struct Candidate {
        let data: Data
        /// Official art is preferred over screenshots when both are good.
        let isArtwork: Bool
    }

    /// The `count` best candidates, best first, cropped to the panel's shape (`aspect`: width / height).
    static func ranked(from candidates: [Candidate], count: Int, aspect: CGFloat) -> [CGImage] {
        candidates
            .compactMap { candidate -> (image: CGImage, score: Double)? in
                guard let image = downsized(candidate.data, shortSide: 1000) else { return nil }
                guard let score = score(image, isArtwork: candidate.isArtwork) else { return nil }
                return (image, score)
            }
            .sorted { $0.score > $1.score }
            .prefix(count)
            .compactMap { crop($0.image, aspect: aspect) }
    }

    /// The biggest person in the picture, in Vision's normalised coordinates.
    private static func mainPerson(in image: CGImage) -> CGRect? {
        let people = VNDetectHumanRectanglesRequest()
        people.upperBodyOnly = true
        try? VNImageRequestHandler(cgImage: image).perform([people])
        return (people.results ?? []).map(\.boundingBox).max { $0.width * $0.height < $1.width * $1.height }
    }

    /// Nil for unusable pictures: too small, banner-shaped, or mostly text (logo art).
    static func score(_ image: CGImage, isArtwork: Bool) -> Double? {
        let ratio = Double(image.width) / Double(image.height)
        // Wide key art (Steam's hero, 3.1:1) is fine when tall enough for a sharp portrait
        // crop; thin banners and small pictures aren't.
        guard image.width >= 700, image.height >= 600, (0.5...3.4).contains(ratio) else { return nil }
        let handler = VNImageRequestHandler(cgImage: image)
        let text = VNRecognizeTextRequest()
        text.recognitionLevel = .fast
        let people = VNDetectHumanRectanglesRequest()
        people.upperBodyOnly = true
        try? handler.perform([text, people])

        let textArea = (text.results ?? []).reduce(0.0) { $0 + Double($1.boundingBox.width * $1.boundingBox.height) }
        guard textArea < 0.06 else { return nil } // a logo or a title card, not a scene

        // A character, and a big one, makes the best inside cover. Official art only wins
        // with one in it: without, it's usually a logo or an emblem.
        let person = (people.results ?? []).map { Double($0.boundingBox.width * $0.boundingBox.height) }.max() ?? 0
        // With nobody in it, a screenshot (a real scene) beats official art (a logo, an emblem).
        var score = person > 0 ? 1 + min(person * 4, 1) + (isArtwork ? 0.3 : 0) : (isArtwork ? 0 : 0.2)
        score -= textArea * 5 // small watermarks still count a little against
        return score
    }

    /// A portrait crop centred on the most eye-catching part of the picture.
    static func crop(_ image: CGImage, aspect: CGFloat) -> CGImage? {
        let w = CGFloat(image.width), h = CGFloat(image.height)
        let cropW = min(w, h * aspect), cropH = min(h, w / aspect)

        var centre = CGPoint(x: w / 2, y: h / 2)
        let saliency = VNGenerateAttentionBasedSaliencyImageRequest()
        if let person = mainPerson(in: image) {
            // Centre on the character, a little below the face so the body fills the panel.
            centre = CGPoint(x: person.midX * w, y: (1 - person.midY) * h + cropH * 0.12)
        } else if (try? VNImageRequestHandler(cgImage: image).perform([saliency])) != nil,
           let box = (saliency.results?.first?.salientObjects ?? []).max(by: { $0.boundingBox.width * $0.boundingBox.height < $1.boundingBox.width * $1.boundingBox.height })?.boundingBox {
            // Vision's origin is bottom-left.
            centre = CGPoint(x: box.midX * w, y: (1 - box.midY) * h)
        }
        let x = min(max(centre.x - cropW / 2, 0), w - cropW)
        let y = min(max(centre.y - cropH / 2, 0), h - cropH)
        return image.cropping(to: CGRect(x: x, y: y, width: cropW, height: cropH).integral)
    }

    /// Scaled so the short side is at most `shortSide`: a wide banner keeps enough height
    /// for a sharp portrait crop.
    private static func downsized(_ data: Data, shortSide: CGFloat) -> CGImage? {
        guard let source = CGImageSourceCreateWithData(data as CFData, nil),
              let props = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
              let w = props[kCGImagePropertyPixelWidth] as? CGFloat, let h = props[kCGImagePropertyPixelHeight] as? CGFloat,
              w > 0, h > 0 else { return nil }
        let scale = min(1, shortSide / min(w, h))
        return CGImageSourceCreateThumbnailAtIndex(source, 0, [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: Int(max(w, h) * scale),
        ] as CFDictionary)
    }
}
