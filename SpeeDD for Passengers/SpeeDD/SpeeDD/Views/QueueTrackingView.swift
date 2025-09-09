import SwiftUI
import MapKit

struct QueueTrackingView: View {
    var prediction: Prediction
    var Swiftalg: Int { pplCount < 9 ? 1 : pplCount < 19 ? 2 : 3}
    @State private var etatracking: Int
    @State private var pplCount: Int
    @State private var isSheetPresented = false
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 22.3365, longitude: 114.2655),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    
    init(prediction: Prediction, algOut: Int, pplCount: Int ) {
        self.prediction = prediction
        self._etatracking = State(initialValue: algOut)
        self._pplCount = State(initialValue: pplCount)
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            
            // Destination
            HStack {
                VStack(alignment: .leading) {
                    Text("Starting Point")
                        .font(.system(size: 16))
                        .padding(.top, 20)
                    
                    Text("HKUST South Gate")
                        .font(.system(size: 16, weight: .bold))
                        .padding(.bottom, 10)
                }
                .padding()
                
                Spacer()
                
                Text("11")
                    .font(.system(size: 64, weight: .bold))
                    .padding()
            }
            
            
            // Time
            HStack(spacing: 10) {
                VStack(alignment: .leading) {
                    
                    HStack(alignment: .center) {
                        Text((Swiftalg == 1) ? (prediction.eta1 == 0 ? "Arrival" : "\(prediction.eta1)") : (Swiftalg == 2 ) ? "\(prediction.eta2)" : "\(prediction.eta3)")
                            .font(.system(size: 24))
                            .foregroundColor(Color(red: 0.56, green: 0.2, blue: 1.0))
                        
                        Text(" min")
                            .font(.system(size: 12))
                    }
                    
                    Text("Queue time")
                        .font(.system(size: 12))
                    
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .topLeading)
                .foregroundStyle(.black)
                .background(.black.opacity(0.05))
                .cornerRadius(8)
                
                Text("+")
                    .foregroundStyle(.black.opacity(0.2))
                    .padding(.horizontal, 4)
                
                VStack(alignment: .leading) {
                    
                    HStack(alignment: .center) {
                        Text("20")
                            .font(.system(size: 24))
                        
                        Text(" min")
                            .font(.system(size: 12))
                    }
                    
                    Text("Travel time")
                        .font(.system(size: 12))
                    
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .topLeading)
                .foregroundStyle(.black)
                .background(.black.opacity(0.05))
                .cornerRadius(8)
            }
            .padding(8)
            .padding(.bottom, 20)
            
            
            // Total Time
            
            HStack {
                VStack (alignment: .leading) {
                    Text("Time to")
                        .font(.system(size: 12))
                    Text("Choi Hung Station")
                        .font(.system(size: 12, weight: .bold))
                }
                
                Spacer()
                
                HStack(alignment: .bottom) {
                    Text("\(((Swiftalg == 1) ? prediction.eta1 : (Swiftalg == 2) ? prediction.eta2 : prediction.eta3) + 20)")
                        .font(.system(size: 24))
                    Text("min")
                        .font(.system(size: 12))
                }
                
            }
            .padding(8)
            
            Spacer()
            
            
            // Map
            ZStack(alignment: .top){
                
                Map(coordinateRegion: $region)
                    .frame(height: 250)
                    .cornerRadius(10)
                    .padding(8)
                    .padding(.vertical, 10)
                
                HStack {
                    Spacer()
                    HStack(alignment: .center, spacing: 0) {
                        Text(prediction.eta1 == 0 ? "Arrival" : "\(prediction.eta1) min")
                            .font(.system(size: 13))
                            .frame(width: 88, height: 22)
                            .background((Swiftalg==1) ? .white : .black.opacity(0))
                            .foregroundColor((Swiftalg==1) ? Color(red: 0.56, green: 0.2, blue: 1.0) : Color(.black))
                            .cornerRadius(8)
                        Text("\(prediction.eta2) min")
                            .font(.system(size: 13))
                            .frame(width: 88, height: 22)
                            .background((Swiftalg==2) ? .white : .black.opacity(0))
                            .foregroundColor((Swiftalg==2) ? Color(red: 0.56, green: 0.2, blue: 1.0) : Color(.black))
                            .cornerRadius(8)
                        Text("\(prediction.eta3) min")
                            .font(.system(size: 13))
                            .frame(width: 88, height: 22)
                            .background((Swiftalg==3) ? .white : .black.opacity(0))
                            .foregroundColor((Swiftalg==3) ? Color(red: 0.56, green: 0.2, blue: 1.0) : Color(.black))
                            .cornerRadius(8)
                    }
                    .frame(width: 272, height: 30, alignment: .leading)
                    .background(Color(red: 0.92, green: 0.94, blue: 0.97).opacity(0.7))
                    .cornerRadius(10)
                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 4)
                    
                    Spacer()
                    
                }
                
            }
            
            Spacer()
            
            
            HStack {
                Spacer()
                Text("Your queuing position")
                    .font(.subheadline)
                Text("\(pplCount)th")
                    .font(.title2)
                    .fontWeight(.bold)
                Spacer()
            }
            .padding(.bottom, 10)
            
            HStack {
                Spacer()
                Button(action: {
                    isSheetPresented = true
                }) {
                    Text("Update your position if it’s incorrect")
                        .font(.subheadline)
                        .foregroundColor(Color(red: 0.56, green: 0.2, blue: 1.0))
                }
                .sheet(isPresented: $isSheetPresented) {
                    UpdatePositionView(position: $pplCount, isPresented: $isSheetPresented)
                }
                Spacer()
            }
            .padding(.bottom, 20)
        }
        .padding()
        .navigationBarTitle("Result - bus", displayMode: .inline)
        .background(Color(red: 0.95, green: 0.95, blue: 0.97))
        .onAppear {
            NotificationCenter.default.addObserver(forName: .eta1Increased, object: nil, queue: .main) { _ in
                self.handleEta1Increase()
            }
        }
        .onDisappear {
            NotificationCenter.default.removeObserver(self, name: .eta1Increased, object: nil)
        }
    }
    
    func handleEta1Increase() {
        // Your custom logic when eta1 increases
        if pplCount > 8 {
            pplCount = pplCount - 8
        }
    }
}

struct UpdatePositionView: View {
    @Binding var position: Int
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack {
            Text("Update Your Position")
                .font(.largeTitle)
                .padding()
            
            Picker("Position", selection: $position) {
                ForEach(1..<31) { index in
                    Text("\(index)th").tag(index)
                }
            }
            .foregroundColor(Color(red: 0.56, green: 0.2, blue: 1.0))
            .pickerStyle(WheelPickerStyle())
            .background(Color(UIColor.systemGray6))
            .cornerRadius(10)
            .padding()
            
            
            Button(action: {
                isPresented = false // Dismiss the sheet
            }) {
                Text("Done")
                    .font(.headline)
                    .padding()
                    .background(Color(red: 0.56, green: 0.2, blue: 1.0))
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding()
        }
        .padding()
    }
}
