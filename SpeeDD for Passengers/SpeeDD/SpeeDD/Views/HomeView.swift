//
//  HomeView.swift
//  SpeeDD
//
//  Created by jimbook on 28/5/2024.
//

import SwiftUI

struct HomeView: View {
    @State private var startingPoint: String = ""
    @State private var destination: String = ""

    var body: some View {
        NavigationView {
            VStack {
                TextField("Your starting point", text: $startingPoint)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .padding(.horizontal)

                TextField("Your destination", text: $destination)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .padding(.horizontal)

                Spacer()

                Text("Favorite Route")
                    .font(.headline)
                    .padding()

                // Example Nearby routes
                VStack(alignment: .leading) {
                    RouteCardView(routeNumber: "91M", routeInfo: "To HKUST (North)", eta: "1m", occupancy: "80/124", queuing: "23")
                    RouteCardView(routeNumber: "11", routeInfo: "To Hang Hau", eta: "5m", occupancy: "16/19", queuing: "23")
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .navigationBarTitle("SPEEDD", displayMode: .inline)
        }
    }
}

struct RouteCardView: View {
    var routeNumber: String
    var routeInfo: String
    var eta: String
    var occupancy: String
    var queuing: String

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("From Diamond Hill")
                    .font(.subheadline)
                Text(routeInfo)
                    .font(.headline)
            }
            Spacer()
            Text(eta)
                .font(.headline)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 5)
        .padding(.vertical, 5)
    }
}
