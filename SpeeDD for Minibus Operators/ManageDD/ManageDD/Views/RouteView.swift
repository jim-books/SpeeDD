import SwiftUI

struct RouteView: View {
    var body: some View {
        NavigationView {
            VStack {
                ZStack {
                    Image("routemanage")
                        .resizable()
                        .ignoresSafeArea()
                        .scaledToFill()
                    
                    VStack(spacing: 0) {
                        // Button 1
                        NavigationLink(destination: DestinationView1()) {
                            Text("Go to View 1")
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(Color.blue.opacity(0))
                                .foregroundColor(.white.opacity(0))
                                .font(.title)
                                .multilineTextAlignment(.center)
                        }
                        
                        // Button 2
                        NavigationLink(destination: DestinationView2()) {
                            Text("Go to View 2")
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(Color.blue.opacity(0))
                                .foregroundColor(.white.opacity(0))
                                .font(.title)
                                .multilineTextAlignment(.center)
                        }
                        
                        // Button 3
                        NavigationLink(destination: DestinationView3()) {
                            Text("Go to View 3")
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(Color.blue.opacity(0))
                                .foregroundColor(.white.opacity(0))
                                .font(.title)
                                .multilineTextAlignment(.center)
                        }
                    }
                    .edgesIgnoringSafeArea(.all)
                }
            }
        }
    }
}

struct DestinationView1: View {
    var body: some View {
        VStack {
            Image("car1")
                .resizable()
                .ignoresSafeArea()
                .scaledToFill()
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DestinationView2: View {
    var body: some View {
        VStack {
            Image("car2")
                .resizable()
                .ignoresSafeArea()
                .scaledToFill()
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DestinationView3: View {
    var body: some View {
        VStack {
            Image("car3")
                .resizable()
                .ignoresSafeArea()
                .scaledToFill()
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}
