//
//  FrameDecoder.swift
//  VideoStream
//
//  Created by Ranjith on 06/12/25.
//

// VideoStreaming/Camera/FrameDecoder.swift
import UIKit

struct FrameDecoder {
    func decode(_ data: Data) -> UIImage? {
        UIImage(data: data)
    }
}

