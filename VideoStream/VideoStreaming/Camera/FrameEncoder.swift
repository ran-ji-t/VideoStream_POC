//
//  FrameEncoder.swift
//  VideoStream
//
//  Created by Ranjith on 06/12/25.
//

// VideoStreaming/Camera/FrameEncoder.swift
import UIKit
import VideoToolbox

struct FrameEncoder {
    func encode(buffer: CVPixelBuffer) -> Data? {
        var cgImage: CGImage?
        VTCreateCGImageFromCVPixelBuffer(buffer, options: nil, imageOut: &cgImage)
        guard let cg = cgImage else { return nil }
        let ui = UIImage(cgImage: cg)
        return ui.jpegData(compressionQuality: 0.4)
    }
    
    func previewImage(from buffer: CVPixelBuffer) -> UIImage? {
        var cgImage: CGImage?
        VTCreateCGImageFromCVPixelBuffer(buffer, options: nil, imageOut: &cgImage)
        guard let cg = cgImage else { return nil }
        return UIImage(cgImage: cg)
    }
}


