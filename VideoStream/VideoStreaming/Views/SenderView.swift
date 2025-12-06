//
//  SenderView.swift
//  VideoStream
//
//  Created by Ranjith on 06/12/25.
//

// VideoStreaming/Views/SenderView.swift
import SwiftUI

struct SenderView: View {
    @StateObject private var camera = CameraFramePublisher()
    private let transport = InMemoryTransport.shared
    
    var body: some View {
        VStack {
            Text("Sender").font(.headline)
            
            // Preview
            if let img = camera.previewImage {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFit()
                    .frame(height: .infinity)
                    .cornerRadius(8)
                    .shadow(radius: 4)
            } else if camera.permissionDenied {
                Rectangle()
                    .foregroundColor(.gray)
                    .overlay(Text("Camera Permission Denied").foregroundColor(.white))
                    .frame(height: 240)
            } else {
                Rectangle()
                    .foregroundColor(.black)
                    .overlay(Text("Starting Camera...").foregroundColor(.white))
                    .frame(height: 240)
            }
            
            // Start / Stop Streaming
            HStack {
                Button("Start Streaming") {
                    camera.startStreaming()
                }
                .padding()
                .background(Color.green.opacity(0.7))
                .cornerRadius(8)
                .foregroundColor(.white)
                
                Button("Stop Streaming") {
                    camera.stopStreaming()
                }
                .padding()
                .background(Color.red.opacity(0.7))
                .cornerRadius(8)
                .foregroundColor(.white)
            }
        }
        .onReceive(camera.framePublisher) { frame in
            transport.send(frame)
        }
    }
}


