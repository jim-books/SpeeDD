//
//  SpeeDDApp.swift
//  SpeeDD
//
//  Created by jimbook on 28/5/2024.
//

import SwiftUI

@main
struct SpeeDDApp: App {
    
    @State private var isActive = false
    @State private var opacity = 0.0

    
    var body: some Scene {
        WindowGroup {
            if isActive {
                SearchResultsView()
            } else {
                Image("splashscreen")
                    .resizable()
                    .opacity(opacity)
                    .ignoresSafeArea()
                    .scaledToFill()
                    .onAppear {
                        withAnimation(.easeIn(duration: 1.2))
                        {
                            opacity = 1.0
                        }
                    }
                    .onAppear {
                        DispatchQueue.main.asyncAfter (deadline: .now() + 2.0) { withAnimation {
                            self.isActive = true
                        }
                    }
            }
                
            }
        }
    }
}
