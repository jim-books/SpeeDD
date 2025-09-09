//
//  ViewModel.swift
//  SpeeDD
//
//  Created by jimbook on 28/5/2024.
//

import SwiftUI
import Combine

class PredictionViewModel: ObservableObject {
    let mode = 3 // 1: Hardcode 2: PHP 3: JSON Other: Random
    let hardcodeTick = 5
    
    @Published var prediction: Prediction? {
        didSet {
            if let oldValue = oldValue, let newValue = prediction {
                if newValue.eta1 > oldValue.eta1 {
                    eta1Increased()
                }
            }
        }
    }

    private var cancellable: AnyCancellable?
    private var timer: AnyCancellable?
    private var predictions: [Prediction] = []
    @State private var currentIndex = 0
    private let startTimeKey = "startTimeKey"
    private var savedTime: Date?
    
    init() {
        // URL Fetch
        fetchPredictionsFromURL()
        timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect().sink { _ in
            self.fetchPredictionsFromURL()
        }
    }
    
    func eta1Increased() {
        // Post a notification
        NotificationCenter.default.post(name: .eta1Increased, object: nil)
    }
    
    func fetchPredictionsFromURL() {
        guard var urlComponents = URLComponents(string: "http://yeet.esy.es/real_time.json") else {
            print("Invalid URL")
            return
        }

        // Add cache-busting parameter
        urlComponents.queryItems = [
            URLQueryItem(name: "nocache", value: "\(Date().timeIntervalSince1970)")
        ]

        guard let url = urlComponents.url else {
            print("Failed to construct URL with cache-busting parameter")
            return
        }

        var request = URLRequest(url: url)
        request.cachePolicy = .reloadIgnoringLocalCacheData // Ensure no caching
        request.timeoutInterval = 10 // Optional: adjust the timeout interval

        cancellable = URLSession.shared.dataTaskPublisher(for: request)
            .tryMap { output -> Data in
                guard let httpResponse = output.response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                    throw URLError(.badServerResponse)
                }
                return output.data
            }
            .handleEvents(receiveOutput: { data in
                if let jsonString = String(data: data, encoding: .utf8) {
                    print("Raw JSON response: \(jsonString)")
                }
            })
            .decode(type: [Prediction].self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .catch { error -> Just<[Prediction]> in
                print("Error fetching data: \(error)")
                return Just([])
            }
            .sink { [weak self] predictions in
                self?.predictions = predictions
                self?.prediction = self?.predictions.first
            }
    }
    
    func PHPfetchPrediction() {
        guard let url = URL(string: "http://yeet.esy.es/jimmy.php") else {
            print("Invalid URL")
            return
        }

        var request = URLRequest(url: url)
        request.cachePolicy = .reloadIgnoringLocalCacheData

        cancellable = URLSession.shared.dataTaskPublisher(for: request)
            .tryMap { output -> Data in
                guard let httpResponse = output.response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                    throw URLError(.badServerResponse)
                }
                return output.data
            }
            .handleEvents(receiveOutput: { data in
                            if let jsonString = String(data: data, encoding: .utf8) {
                                print("Raw JSON response: \(jsonString)")
                            }
                        })
            .decode(type: Prediction?.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .catch { error -> Just<Prediction?> in
                print("Error fetching data: \(error)")
                return Just(nil)
            }
            .assign(to: \.prediction, on: self)
    }
}

extension Notification.Name {
    static let eta1Increased = Notification.Name("eta1Increased")
}
