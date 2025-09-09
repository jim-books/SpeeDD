//
//  Driver Model.swift
//  SpeeDD
//
//  Created by jimbook on 27/5/2024.
//

import Foundation

// Driver model
struct Driver: Identifiable {
    let id = UUID()
    let name: String
    let license: String
    let dateTime: Date
}
