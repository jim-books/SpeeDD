//
//  QRScanner.swift
//  SpeeDD
//
//  Created by jimbook on 27/5/2024.
//

import SwiftUI
import AVFoundation

struct QRCodeScannerView: UIViewControllerRepresentable {
    var onFound: (String) -> Void
    var onCancel: () -> Void
    
    func makeCoordinator() -> Coordinator {
        return Coordinator(onFound: onFound, onCancel: onCancel)
    }
    
    func makeUIViewController(context: Context) -> UIViewController {
        let viewController = UIViewController()
        context.coordinator.setupCaptureSession(viewController: viewController)
        return viewController
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
    
    class Coordinator: NSObject, AVCaptureMetadataOutputObjectsDelegate {
        var onFound: (String) -> Void
        var onCancel: () -> Void
        var captureSession: AVCaptureSession?
        
        init(onFound: @escaping (String) -> Void, onCancel: @escaping () -> Void) {
            self.onFound = onFound
            self.onCancel = onCancel
        }
        
        func setupCaptureSession(viewController: UIViewController) {
            let captureSession = AVCaptureSession()
            guard let videoCaptureDevice = AVCaptureDevice.default(for: .video) else { return }
            let videoInput: AVCaptureDeviceInput
            
            do {
                videoInput = try AVCaptureDeviceInput(device: videoCaptureDevice)
            } catch {
                return
            }
            
            if captureSession.canAddInput(videoInput) {
                captureSession.addInput(videoInput)
            } else {
                return
            }
            
            let metadataOutput = AVCaptureMetadataOutput()
            
            if captureSession.canAddOutput(metadataOutput) {
                captureSession.addOutput(metadataOutput)
                metadataOutput.setMetadataObjectsDelegate(self, queue: DispatchQueue.main)
                metadataOutput.metadataObjectTypes = [.qr]
            } else {
                return
            }
            
            let previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
            previewLayer.frame = viewController.view.layer.bounds
            previewLayer.videoGravity = .resizeAspectFill
            viewController.view.layer.addSublayer(previewLayer)
            
            captureSession.startRunning()
            self.captureSession = captureSession
            
            let cancelButton = UIButton(type: .system)
            cancelButton.setTitle("Cancel", for: .normal)
            cancelButton.addTarget(self, action: #selector(cancelScanning), for: .touchUpInside)
            cancelButton.frame = CGRect(x: 20, y: 40, width: 60, height: 30)
            viewController.view.addSubview(cancelButton)
        }
        
        @objc func cancelScanning() {
            captureSession?.stopRunning()
            onCancel()
        }
        
        func metadataOutput(_ output: AVCaptureMetadataOutput, didOutput metadataObjects: [AVMetadataObject], from connection: AVCaptureConnection) {
            if let metadataObject = metadataObjects.first {
                guard let readableObject = metadataObject as? AVMetadataMachineReadableCodeObject else { return }
                guard let stringValue = readableObject.stringValue else { return }
                AudioServicesPlaySystemSound(SystemSoundID(kSystemSoundID_Vibrate))
                onFound(stringValue)
                captureSession?.stopRunning()
            }
        }
    }
}
