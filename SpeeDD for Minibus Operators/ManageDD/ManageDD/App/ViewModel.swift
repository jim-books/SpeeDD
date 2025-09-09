//
//  ViewModel.swift
//  SpeeDD
//
//  Created by jimbook on 27/5/2024.
//

import SwiftUI
import Combine
import CoreImage.CIFilterBuiltins

class DriverRecordViewModel: ObservableObject {
    @Published var drivers: [Driver] = []
    @Published var selectedDriver: String = ""
    @Published var scannedLicense: String = ""
    @Published var currentDate: Date = Date()
    @Published var isShowingScanner: Bool = false
    @Published var isShowingResult: Bool = false
    @Published var generatedQRCode: UIImage? = nil
    
    func addDriverRecord() {
        let driver = Driver(name: selectedDriver, license: scannedLicense, dateTime: currentDate)
        drivers.append(driver)
    }
    
    func reset() {
        scannedLicense = ""
        selectedDriver = ""
        isShowingResult = false
        generatedQRCode = nil
    }
    
    func generateQRCode(from string: String) -> UIImage? {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        filter.message = Data(string.utf8)
        
        guard let outputImage = filter.outputImage else { return nil }
        
        let transform = CGAffineTransform(scaleX: 10, y: 10) // Scale up the image
        let scaledImage = outputImage.transformed(by: transform)
        
        if let cgImage = context.createCGImage(scaledImage, from: scaledImage.extent) {
            return UIImage(cgImage: cgImage)
        }
        
        return nil
    }
    
    func handleQRCodeScanResult(_ result: String) {
        scannedLicense = result
        isShowingResult = true
        generatedQRCode = generateQRCode(from: "New QR Code based on \(result)")
    }
}
