//
//  InMemoryTransport.swift
//  VideoStream
//
//  Created by Ranjith on 06/12/25.
//

// VideoStreaming/Transport/InMemoryTransport.swift
import Foundation
import Combine

final class InMemoryTransport: FrameTransport {
    static let shared = InMemoryTransport()
    let framePublisher = PassthroughSubject<Data, Never>()

    private init() {}

    func send(_ data: Data) {
        framePublisher.send(data)
    }
}

