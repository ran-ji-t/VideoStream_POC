//
//  ReceiverView.swift
//  VideoStream
//
//  Created by Ranjith on 06/12/25.
//

// VideoStreaming/Views/ReceiverView.swift
import SwiftUI

struct ReceiverView: View {
    @State private var image: UIImage?
    private let transport = InMemoryTransport.shared
    private let decoder = FrameDecoder()

    var body: some View {
        VStack {
            Text("Receiver")
                .font(.headline)

            if let ui = image {
                Image(uiImage: ui)
                    .resizable()
                    .scaledToFit()
                    .frame(height: .infinity)
                    .cornerRadius(8)
                    .shadow(radius: 4)
            } else {
                Rectangle()
                    .foregroundColor(.gray)
                    .overlay(Text("Waiting for frames...").foregroundColor(.white))
                    .frame(height: 240)
            }
        }
        .onReceive(transport.framePublisher) { data in
            if let decoded = decoder.decode(data) {
                self.image = decoded
            }
        }
    }
}


