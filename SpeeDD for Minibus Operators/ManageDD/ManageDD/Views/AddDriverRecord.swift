//
//  AddDriverRecord.swift
//  SpeeDD
//
//  Created by jimbook on 27/5/2024.
//

import SwiftUI

struct AddDriverRecordView: View {
    @EnvironmentObject var viewModel: DriverRecordViewModel
    @Binding var selectedTab: Int
    
    var body: some View {
        VStack {
            Image("header")
            Spacer()
            VStack {
                if let qrCodeImage = viewModel.generatedQRCode {
                    Image(uiImage: qrCodeImage)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .padding(.horizontal, 70)
                        .padding(.vertical, 10)
                        .foregroundColor(Constants.primaryMain)
                } else {
                    Image(systemName: "qrcode")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .padding(.horizontal, 70)
                        .padding(.vertical, 10)
                        .foregroundColor(.gray)
                }
                if viewModel.isShowingResult {
                    VStack {
                        HStack {
                            HStack(alignment: .center, spacing: 10) {
                                Text(viewModel.scannedLicense)
                                    .font(
                                        Font.custom("Inter", size: 32)
                                            .weight(.bold)
                                    )
                                    .foregroundColor(Constants.primaryMain)
                            }
                            .padding(10)
                            .background(.white)
                            .cornerRadius(8)
                            
                            VStack(alignment: .leading) {
                                Text(viewModel.currentDate, style: .time)
                                    .foregroundColor(.white)
                                
                                Text(viewModel.currentDate, style: .date)
                                    .foregroundColor(.white)
                            }
                            .padding(.horizontal, 10)
                        }
                        .padding(8)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .background(Constants.primaryMain)
                        .cornerRadius(16)
                    }
                    .padding(.horizontal, 30)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .cornerRadius(16)
                    .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
                    .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
                    
                    VStack {
                        VStack(alignment: .leading) {
                            Text("Choose a Driver")
                                .foregroundColor(.black)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                            Picker("Choose a driver", selection: $viewModel.selectedDriver) {
                                switch viewModel.scannedLicense {
                                case "IM2FAST":
                                    Text("De Javu").tag("De Javu")
                                    Text("John Cena").tag("John Cena")
                                case "SPEEDDD":
                                    Text("Matt").tag("Matt")
                                    Text("Tom").tag("Tom")
                                    Text("Ziyi").tag("Ziyi")
                                    Text("Jimmy").tag("Jimmy")
                                    Text("Dan").tag("Dan")
                                    Text("Brandon").tag("Brandon")
                                default:
                                    Text("Invalid QR").tag("Invalid")
                                }
                            }
                            .pickerStyle(.menu)
                            .padding(.horizontal)
                            .onAppear(perform: {
                                switch viewModel.scannedLicense {
                                case "IM2FAST":
                                    viewModel.selectedDriver = "De Javu"
                                case "SPEEDDD":
                                    viewModel.selectedDriver = "Matt"
                                default:
                                    viewModel.selectedDriver = ("Invalid")
                                }
                            })
                        }
                        .padding(10)
                        .frame(maxWidth: .infinity)
                        .background(.white)
                        .cornerRadius(16)
                    }
                    .padding(.horizontal, 30)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .cornerRadius(16)
                    .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
                    .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
                    
                    Button(action: {
                        viewModel.addDriverRecord()
                        viewModel.reset()
                        withAnimation {
                            selectedTab = 2 // Switch to the CheckRecordView tab with animation
                        }
                    }) {
                        HStack {
                            Text("Add to Record")
                                .font(.title2)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Constants.primaryMain)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 30)
                    
                    Button(action: {
                        viewModel.isShowingScanner = true
                        viewModel.reset()
                    }) {
                        HStack {
                            Text("Retry")
                                .font(.title2)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.gray)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 30)
                    
                } else {
                    VStack {
                        HStack {
                            HStack(alignment: .center, spacing: 10) {
                                Text("XXXXXXX")
                                    .font(
                                        Font.custom("Inter", size: 32)
                                            .weight(.bold)
                                    )
                                    .foregroundColor(.gray)
                            }
                            .padding(10)
                            .background(.white)
                            .cornerRadius(8)
                            
                            VStack(alignment: .leading) {
                                Text("XX:XX")
                                    .foregroundColor(.white)
                                
                                Text("0000 Jan 00")
                                    .foregroundColor(.white)
                            }
                            .padding(.horizontal, 10)
                        }
                        .padding(8)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .background(.gray)
                        .cornerRadius(16)
                    }
                    .padding(.horizontal, 30)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .cornerRadius(16)
                    .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
                    .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
                    
                    VStack {
                        VStack {
                            Text("Choose a Driver")
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                            Picker("Choose a driver", selection: $viewModel.selectedDriver) {
                                Text("Driver")
                            }
                            .pickerStyle(.menu)
                            .tint(.white)
                            .disabled(true)
                            .padding(.horizontal)
                        }
                        .padding(10)
                        .frame(maxWidth: .infinity)
                        .background(.gray)
                        .cornerRadius(16)
                    }
                    .padding(.horizontal, 30)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .cornerRadius(16)
                    .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
                    .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
                    
                    Button(action: {
                        viewModel.isShowingScanner = true
                    }) {
                        HStack {
                            Image(systemName: "qrcode.viewfinder")
                            Text("Scan QR Code")
                                .font(.title2)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Constants.primaryMain)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 30)
                }
                
            }
            Spacer()
        }
        .sheet(isPresented: $viewModel.isShowingScanner) {
            CustomCameraView(
                onScan: { result in
                    viewModel.handleQRCodeScanResult(result)
                    viewModel.isShowingScanner = false
                },
                onCancel: {
                    viewModel.isShowingScanner = false
                }
            )
            .background(Color(red: 0.95, green: 0.95, blue: 0.97))
        }
    }
}
    
    //    VStack {
    //        Image("header")
    //        VStack {
    //
    //            if let qrCodeImage = viewModel.generatedQRCode {
    //                Image(uiImage: qrCodeImage)
    //                    .resizable()
    //                    .aspectRatio(contentMode: .fit)
    //                    .padding(.horizontal, 70)
    //                    .padding(.vertical, 10)
    //                    .foregroundColor(Constants.primaryMain)
    //            } else {
    //                Image(systemName: "qrcode")
    //                    .resizable()
    //                    .aspectRatio(contentMode: .fit)
    //                    .padding(.horizontal, 70)
    //                    .padding(.vertical, 10)
    //                    .foregroundColor(.gray)
    //            }
    //
    //            if viewModel.isShowingResult {
    //                VStack {
    //                    HStack {
    //                        HStack(alignment: .center, spacing: 10) {
    //                            Text(viewModel.scannedLicense)
    //                                .font(
    //                                    Font.custom("Inter", size: 32)
    //                                        .weight(.bold)
    //                                )
    //                                .foregroundColor(Constants.primaryMain)
    //                        }
    //                        .padding(10)
    //                        .background(.white)
    //                        .cornerRadius(8)
    //
    //                        VStack(alignment: .leading) {
    //                            Text(viewModel.currentDate, style: .time)
    //                                .foregroundColor(.white)
    //
    //                            Text(viewModel.currentDate, style: .date)
    //                                .foregroundColor(.white)
    //                        }
    //                        .padding(.horizontal, 10)
    //                    }
    //                    .padding(8)
    //                    .frame(maxWidth: .infinity, alignment: .center)
    //                    .background(Constants.primaryMain)
    //                    .cornerRadius(16)
    //                }
    //                .padding(.horizontal, 30)
    //                .frame(maxWidth: .infinity, alignment: .center)
    //                .cornerRadius(16)
    //                .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
    //                .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
    //
    //                VStack {
    //                    VStack(alignment: .leading) {
    //                        Text("Choose a Driver")
    //                            .foregroundColor(.black)
    //                            .multilineTextAlignment(.center)
    //                            .padding(.horizontal)
    //                        Picker("Choose a driver", selection: $viewModel.selectedDriver) {
    //                            switch viewModel.scannedLicense {
    //                            case "IM2FAST":
    //                                Text("De Javu").tag("De Javu")
    //                                Text("John Cena").tag("John Cena")
    //                            case "SPEEDDD":
    //                                Text("Matt").tag("Matt")
    //                                Text("Tom").tag("Tom")
    //                                Text("Ziyi").tag("Ziyi")
    //                                Text("Jimmy").tag("Jimmy")
    //                                Text("Dan").tag("Dan")
    //                                Text("Brandon").tag("Brandon")
    //                            default:
    //                                Text("Invalid QR").tag("Invalid")
    //                            }
    //                        }
    //                        .pickerStyle(.menu)
    //                        .padding(.horizontal)
    //                        .onAppear(perform: {
    //                            switch viewModel.scannedLicense {
    //                            case "IM2FAST":
    //                                viewModel.selectedDriver = "De Javu"
    //                            case "SPEEDDD":
    //                                viewModel.selectedDriver = "Matt"
    //                            default:
    //                                viewModel.selectedDriver = ("Invalid")
    //                            }
    //                        })
    //                    }
    //                    .padding(10)
    //                    .frame(maxWidth: .infinity)
    //                    .background(.white)
    //                    .cornerRadius(16)
    //                }
    //                .padding(.horizontal, 30)
    //                .frame(maxWidth: .infinity, alignment: .center)
    //                .cornerRadius(16)
    //                .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
    //                .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
    //
    //                Button(action: {
    //                    viewModel.addDriverRecord()
    //                    viewModel.reset()
    //                    withAnimation {
    //                        selectedTab = 1 // Switch to the CheckRecordView tab with animation
    //                    }
    //                }) {
    //                    HStack {
    //                        Text("Add to Record")
    //                            .font(.title2)
    //                    }
    //                    .padding()
    //                    .frame(maxWidth: .infinity)
    //                    .background(Constants.primaryMain)
    //                    .foregroundColor(.white)
    //                    .cornerRadius(10)
    //                }
    //                .padding(.horizontal, 30)
    //
    //                Button(action: {
    //                    viewModel.isShowingScanner = true
    //                    viewModel.reset()
    //                }) {
    //                    HStack {
    //                        Text("Retry")
    //                            .font(.title2)
    //                    }
    //                    .padding()
    //                    .frame(maxWidth: .infinity)
    //                    .background(.gray)
    //                    .foregroundColor(.white)
    //                    .cornerRadius(10)
    //                }
    //                .padding(.horizontal, 30)
    //
    //            } else {
    //                VStack {
    //                    HStack {
    //                        HStack(alignment: .center, spacing: 10) {
    //                            Text("XXXXXXX")
    //                                .font(
    //                                    Font.custom("Inter", size: 32)
    //                                        .weight(.bold)
    //                                )
    //                                .foregroundColor(.gray)
    //                        }
    //                        .padding(10)
    //                        .background(.white)
    //                        .cornerRadius(8)
    //
    //                        VStack(alignment: .leading) {
    //                            Text("XX:XX")
    //                                .foregroundColor(.white)
    //
    //                            Text("0000 Jan 00")
    //                                .foregroundColor(.white)
    //                        }
    //                        .padding(.horizontal, 10)
    //                    }
    //                    .padding(8)
    //                    .frame(maxWidth: .infinity, alignment: .center)
    //                    .background(.gray)
    //                    .cornerRadius(16)
    //                }
    //                .padding(.horizontal, 30)
    //                .frame(maxWidth: .infinity, alignment: .center)
    //                .cornerRadius(16)
    //                .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
    //                .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
    //
    //                VStack {
    //                    VStack {
    //                        Text("Choose a Driver")
    //                            .foregroundColor(.white)
    //                            .multilineTextAlignment(.center)
    //                            .padding(.horizontal)
    //                        Picker("Choose a driver", selection: $viewModel.selectedDriver) {
    //                            Text("Driver")
    //                        }
    //                        .pickerStyle(.menu)
    //                        .tint(.white)
    //                        .disabled(true)
    //                        .padding(.horizontal)
    //                    }
    //                    .padding(10)
    //                    .frame(maxWidth: .infinity)
    //                    .background(.gray)
    //                    .cornerRadius(16)
    //                }
    //                .padding(.horizontal, 30)
    //                .frame(maxWidth: .infinity, alignment: .center)
    //                .cornerRadius(16)
    //                .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
    //                .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
    //
    //                Button(action: {
    //                    viewModel.isShowingScanner = true
    //                }) {
    //                    HStack {
    //                        Image(systemName: "qrcode.viewfinder")
    //                        Text("Scan QR Code")
    //                            .font(.title2)
    //                    }
    //                    .padding()
    //                    .frame(maxWidth: .infinity)
    //                    .background(Constants.primaryMain)
    //                    .foregroundColor(.white)
    //                    .cornerRadius(10)
    //                }
    //                .padding(.horizontal, 30)
    //            }
    //        }
    //        .sheet(isPresented: $viewModel.isShowingScanner) {
    //            CustomCameraView(
    //                onScan: { result in
    //                    viewModel.handleQRCodeScanResult(result)
    //                    viewModel.isShowingScanner = false
    //                },
    //                onCancel: {
    //                    viewModel.isShowingScanner = false
    //                }
    //            )
    //        }
    //        .background(Color(red: 0.95, green: 0.95, blue: 0.97))
    //    }
    //
