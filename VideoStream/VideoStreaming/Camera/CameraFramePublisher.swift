//
//  CameraFramePublisher.swift
//  VideoStream
//

import AVFoundation
import Combine
import UIKit

final class CameraFramePublisher: NSObject, ObservableObject, AVCaptureVideoDataOutputSampleBufferDelegate {
    
    private let session = AVCaptureSession()
    let framePublisher = PassthroughSubject<Data, Never>()
    private let encoder = FrameEncoder()
    
    @Published var previewImage: UIImage?          // <--- live preview
    @Published var permissionDenied: Bool = false // <--- handle permission denied
    
    private var streamingEnabled = false
    
    override init() {
        super.init()
        checkPermissionAndConfigure()
    }
    
    // MARK: - Permission Handling
    private func checkPermissionAndConfigure() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            configureSession()
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { [weak self] granted in
                DispatchQueue.main.async {
                    if granted {
                        self?.configureSession()
                    } else {
                        self?.permissionDenied = true
                    }
                }
            }
        case .denied, .restricted:
            permissionDenied = true
        @unknown default:
            permissionDenied = true
        }
    }
    
    // MARK: - Session Configuration
    private func configureSession() {
        session.beginConfiguration()
        session.sessionPreset = .medium
        
        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front),
              let input = try? AVCaptureDeviceInput(device: device),
              session.canAddInput(input) else {
            print("Failed to create camera input")
            return
        }
        session.addInput(input)
        
        let output = AVCaptureVideoDataOutput()
        output.setSampleBufferDelegate(self, queue: DispatchQueue(label: "camera_frames"))
        if session.canAddOutput(output) {
            session.addOutput(output)
        }
        
        session.commitConfiguration()
        session.startRunning()
    }
    
    // MARK: - Start / Stop Streaming
    func startStreaming() {
        streamingEnabled = true
    }
    
    func stopStreaming() {
        streamingEnabled = false
    }
    
    // MARK: - Delegate
    func captureOutput(_ output: AVCaptureOutput,
                       didOutput sampleBuffer: CMSampleBuffer,
                       from connection: AVCaptureConnection) {
        
        guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        
        // Update preview
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            if let image = self.encoder.previewImage(from: pixelBuffer) {
                self.previewImage = image
            }
        }
        
        // Send frame if streaming enabled
        if streamingEnabled, let data = encoder.encode(buffer: pixelBuffer) {
            framePublisher.send(data)
        }
    }
}
