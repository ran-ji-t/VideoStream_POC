//
//  FrameTransport.swift
//  VideoStream
//
//  Created by Ranjith on 06/12/25.
//

// VideoStreaming/Transport/FrameTransport.swift
import Foundation
import Combine

protocol FrameTransport {
    var framePublisher: PassthroughSubject<Data, Never> { get }
    func send(_ data: Data)
}
