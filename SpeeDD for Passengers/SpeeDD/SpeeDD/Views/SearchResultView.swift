//
//  SearchResultView.swift
//  SpeeDD
//
//  Created by jimbook on 28/5/2024.
//

import SwiftUI

struct SearchResultsView: View {
    @ObservedObject var viewModel = PredictionViewModel()
    @State private var showStartButton = true
    
    var body: some View {
        
        VStack {
            
            Image("searchresult")
                .padding(.top, 18)
                .padding(.bottom, 13)
            
            VStack {
                HStack {
                    Image(systemName: "asterisk")
                        .padding(.vertical)
                        .padding(.horizontal, 5)
                    TextField("Starting Point", text: .constant("HKUST South Gate"))
                        .padding()
                        .font(.custom("Inter", size: 14))
                        .background(.white)
                        .cornerRadius(8)
                }
                
                HStack {
                    Image(systemName: "mappin.and.ellipse")
                        .padding(.vertical)
                        .padding(.horizontal, 5)
                    TextField("Destination", text: .constant("Choi Hung MTR Station"))
                        .padding()
                        .font(.custom("Inter", size: 14))
                        .background(.white)
                        .cornerRadius(8)
                }
            }
            .padding()
            
            if let prediction = viewModel.prediction {
                VStack(alignment: .leading) {
                    Text("Best Option")
                        .font(.headline)
                        .padding(.leading)
                    
                    BestOptionView(prediction: prediction)
                        .padding(.horizontal)
                        .padding(.bottom, 20)
                    
                    Text("Other Options")
                        .font(.headline)
                        .padding(.leading)
                    
                    // Example data for other options
                    OtherOptionView()
                        .padding(.horizontal)
                }
            } else {
                Text("Loading...")
                    .padding()
            }
            
            Spacer()
        }
        .navigationBarTitle("Search Result", displayMode: .inline)
        .background(Color(red: 0.95, green: 0.95, blue: 0.97))
    }
}

struct BestOptionView: View {
    var prediction: Prediction
    @State private var navigateToQueueTracking = false
    @State private var isTracking = false
    
    var body: some View {
        VStack {
            HStack {
                Text("11")
                    .font(.headline)
                    .padding(8)
                    .padding(.horizontal, 8)
                    .background(Color(red: 0.15, green: 0.68, blue: 0.36))
                    .foregroundColor(.white)
                    .cornerRadius(8)
                Spacer()
                Text("Arrivals")
                    .font(.custom("Inter", size: 12))
                    .padding(.trailing)
                    .foregroundColor(.black.opacity(0.3))
                Text("\(prediction.eta1) min")
                    .foregroundColor(prediction.algOut==1 ? .black.opacity(0.5) : .black.opacity(0.3))
                    .font(.system(size: 14))
                Spacer()
                Text("\(prediction.eta2) min")
                    .foregroundColor(prediction.algOut==2 ? .black.opacity(0.5) : .black.opacity(0.3))
                    .font(.system(size: 14))
                Spacer()
                Text("\(prediction.eta3) min")
                    .foregroundColor(prediction.algOut==3 ? .black.opacity(0.5) : .black.opacity(0.3))
                    .font(.system(size: 14))

            }
            .padding()
            
            HStack {
                switch prediction.algOut {
                case 1: Label("Shall get on next minibus", systemImage: "1.circle")
                        .font(.custom("Inter", size: 14))
                case 2: Label("Shall wait for 2nd minibus", systemImage: "2.circle")
                        .font(.custom("Inter", size: 14))
                case 3: Label("Shall wait for 2nd minibus", systemImage: "3.circle")
                        .font(.custom("Inter", size: 14))
                default: Text("")
                        .font(.custom("Inter", size: 14))
                }
                
                Spacer()
                
                Text("People Queuing: \(prediction.pplCount)")
                    .font(.system(size: 12))
                    .foregroundColor(.black.opacity(0.3))
            }
            .padding(.horizontal)
            
            HStack {
                VStack(alignment: .leading) {
                    Text("\(prediction.queuingtime) m")
                        .font(.custom("Inter", size: 24))
                    
                    Text("Queue time")
                        .font(.custom("Inter", size: 12))
                    
                }
                .padding()
                .foregroundStyle(.black)
                .background(.black.opacity(0.05))
                .cornerRadius(8)
                
                Spacer()
                Text("+")
                    .foregroundStyle(.black.opacity(0.2))
                Spacer()
                
                VStack(alignment: .leading) {
                    Text("20 m")
                        .font(.custom("Inter", size: 24))
                    
                    Text("Travel time")
                        .font(.custom("Inter", size: 12))
                    
                }
                .padding()
                .foregroundStyle(.black)
                .background(.black.opacity(0.05))
                .cornerRadius(8)
                
                Spacer()
                Text("=")
                    .foregroundStyle(.black.opacity(0.2))
                Spacer()
                
                VStack(alignment: .leading) {
                    Text("\(prediction.queuingtime + 20) m")
                        .font(.custom("Inter", size: 24))
                    
                    Text("Total time")
                        .font(.custom("Inter", size: 12))
                }
                .padding()
                .foregroundStyle(.white)
                .background(.black)
                .cornerRadius(8)
            }
            .padding()
        }
        .background(.white)
        .cornerRadius(16)
        .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
        .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
        .onTapGesture {
            isTracking = true
        }
        .sheet(isPresented: $isTracking) {
            QueueTrackingView(prediction: prediction, algOut: prediction.algOut, pplCount: prediction.pplCount)
        }
    }
}

struct OtherOptionView: View {
    var routeNumber = "91M"
    var eta = 3
    var eta2 = 15
    var eta3 = 17
    var travelTime =  20
    @State private var isTracking = false
    
    
    var body: some View {
        
        
        VStack {
            HStack {
                Text(routeNumber)
                    .font(.headline)
                    .padding(8)
                    .background(Color(red: 0.86, green: 0.23, blue: 0.23))
                    .foregroundColor(.white)
                    .cornerRadius(8)
                Spacer()
                Text("Arrivals")
                    .font(.custom("Inter", size: 12))
                    .padding(.trailing)
                
                    .foregroundColor(.black.opacity(0.3))
                Text("\(eta) min")
                    .font(.system(size: 14))
                    .foregroundColor(.black.opacity(0.3))
                Spacer()
                Text("\(eta2) min")
                    .font(.system(size: 14))
                    .foregroundColor(.black.opacity(0.3))
                Spacer()
                Text("\(eta3) min")
                    .font(.system(size: 14))
                    .foregroundColor(.black.opacity(0.5))
            }
            .padding()
            
            HStack {
                Label("Shall wait for 3rd bus", systemImage: "3.circle")
                    .font(.custom("Inter", size: 14))
                Spacer()
                Text("People Queuing: 40")
                    .font(.custom("Inter", size: 12))
                    .foregroundColor(.black.opacity(0.3))
            }
            .padding(.horizontal)
            
            HStack {
                VStack(alignment: .leading) {
                    Text("\(eta3) m")
                        .font(.custom("Inter", size: 24))
                    
                    Text("Queue time")
                        .font(.custom("Inter", size: 12))
                    
                }
                .padding()
                .foregroundStyle(.black)
                .background(.black.opacity(0.05))
                .cornerRadius(8)
                
                Spacer()
                Text("+")
                    .foregroundStyle(.black.opacity(0.2))
                Spacer()
                
                VStack(alignment: .leading) {
                    Text("20 m")
                        .font(.custom("Inter", size: 24))
                    
                    Text("Travel time")
                        .font(.custom("Inter", size: 12))
                    
                }
                .padding()
                .foregroundStyle(.black)
                .background(.black.opacity(0.05))
                .cornerRadius(8)
                
                Spacer()
                Text("=")
                    .foregroundStyle(.black.opacity(0.2))
                Spacer()
                
                VStack(alignment: .leading) {
                    Text("\(eta3 + 20) m")
                        .font(.custom("Inter", size: 24))
                    
                    Text("Total time")
                        .font(.custom("Inter", size: 12))
                }
                .padding()
                .foregroundStyle(.white)
                .background(.black)
                .cornerRadius(8)
            }
            .padding()
        }
        .background(.white)
        .cornerRadius(16)
        .shadow(color: Color(red: 0.08, green: 0, blue: 1).opacity(0.1), radius: 10, x: 0, y: 4)
        .shadow(color: Color(red: 0, green: 0.51, blue: 0.98).opacity(0.1), radius: 10, x: 0, y: -4)
        .onTapGesture {
            isTracking = true
        }
        .sheet(isPresented: $isTracking) {
            
                NavigationStack {
                    Text("Why take a bus when you can take a minibus :)")
                        .multilineTextAlignment(.center)
                    
                        .font(.largeTitle)
                        .foregroundColor(Color(red: 0.56, green: 0.2, blue: 1.0))
                        .padding(30)
                        .onTapGesture {
                            isTracking = false
                        }
                }
                .background(Color(red: 0.95, green: 0.95, blue: 0.97))
        }
    }
}


