//
//  SplitScreenView.swift
//  VideoStream
//
//  Created by Ranjith on 06/12/25.
//

// VideoStreaming/Views/SplitScreenView.swift
import SwiftUI

struct SplitScreenView: View {
    var body: some View {
        VStack {
            SenderView()
            Divider()
            ReceiverView()
        }
    }
}

