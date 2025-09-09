//
//  SpeeDDApp.swift
//  SpeeDD
//
//  Created by jimbook on 25/5/2024.
//

import SwiftUI

@main
struct MinibusStationApp: App {
    @StateObject private var viewModel = DriverRecordViewModel()
    @State private var selectedTab: Int = 0
    
    var body: some Scene {
        WindowGroup {
            TabView(selection: $selectedTab) {
                
                RouteView()
                    .tabItem {
                        Label("Route View", systemImage: "road.lanes")
                    }
                    .tag(0)
                
                CheckRecordView()
                    .tabItem {
                        Label("Check Record", systemImage: "list.bullet")
                    }
                    .tag(2)
                
                AddDriverRecordView(selectedTab: $selectedTab)
                    .background(Color(red: 0.95, green: 0.95, blue: 0.97))
                    .tabItem {
                        Label("Add Record", systemImage: "plus")
                    }
                    .tag(1)
            }
            .environmentObject(viewModel)
        }
    }
}

struct Constants {
    static let primaryMain: Color = Color(red: 0, green: 0.65, blue: 0.44)
}


