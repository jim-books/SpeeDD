//
//  QueueTrackingView.swift
//  SpeeDD
//
//  Created by jimbook on 28/5/2024.
//

import SwiftUI

struct ArchiveQueueTrackingView: View {
    var prediction: Prediction
    @State private var etatracking: Int
    
    init(prediction: Prediction, etatracking: Int) {
        self.prediction = prediction
        self._etatracking = State(initialValue: etatracking)
    }
    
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
                Text("Next Arrival")
                    .font(.custom("Inter", size: 12))
                Text("\(prediction.eta1) min")
                Spacer()
                Text("\(prediction.eta2) min")
                    .foregroundColor(.black.opacity(0.3))
                Spacer()
                Text("\(prediction.eta3) min")
                    .foregroundColor(.black.opacity(0.3))
            }
            .padding()
            
            HStack {
                switch etatracking {
                case 1: Text("✅ You can get on the next minibus")
                        .foregroundColor(.black.opacity(0.3))
                        .font(.custom("Inter", size: 14))
                case 2: Text("")
                        .foregroundColor(.black.opacity(0.3))
                        .font(.custom("Inter", size: 14))
                case 3: Text("⚠️ Need to wait for 3rd minibus")
                        .foregroundColor(.black.opacity(0.3))
                        .font(.custom("Inter", size: 14))
                default: Text("")
                        .foregroundColor(.black.opacity(0.3))
                        .font(.custom("Inter", size: 14))
                }
                
                Spacer()
                Text("People Queuing: \(prediction.pplCount)")
                    .font(.custom("Inter", size: 10))
                    .foregroundColor(.black.opacity(0.3))
            }
            .padding(.horizontal)
            
            HStack {
                VStack(alignment: .leading) {
                    Text(" m")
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

        }
}
