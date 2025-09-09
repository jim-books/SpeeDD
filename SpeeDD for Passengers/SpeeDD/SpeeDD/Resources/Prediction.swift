import Foundation

struct Prediction: Identifiable, Codable {
    let id = UUID()
    var timestamp: String
    var eta1: Int
    var eta2: Int
    var eta3: Int
    var algOut: Int
    var pplCount: Int
    var predictionTime: Int

    var queuingtime: Int {
        switch algOut {
        case 1: return eta1
        case 2: return eta2
        case 3: return eta3
        default: return eta1
        }
    }

    enum CodingKeys: String, CodingKey {
        case timestamp = "time"
        case eta1
        case eta2
        case eta3
        case algOut = "alg_out"
        case pplCount = "ppl_count"
        case predictionTime = "prediction_time"
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        timestamp = try container.decode(String.self, forKey: .timestamp)
        eta1 = try container.decodeIfPresent(Int.self, forKey: .eta1) ?? 0
        eta2 = try container.decodeIfPresent(Int.self, forKey: .eta2) ?? 0
        eta3 = try container.decodeIfPresent(Int.self, forKey: .eta3) ?? 0
        algOut = try container.decodeIfPresent(Int.self, forKey: .algOut) ?? 0
        pplCount = try container.decodeIfPresent(Int.self, forKey: .pplCount) ?? 0
        predictionTime = try container.decodeIfPresent(Int.self, forKey: .predictionTime) ?? 0
    }

    init(timestamp: String, eta1: Int, eta2: Int, eta3: Int, algOut: Int, pplCount: Int, predictionTime: Int) {
        self.timestamp = timestamp
        self.eta1 = eta1
        self.eta2 = eta2
        self.eta3 = eta3
        self.algOut = algOut
        self.pplCount = pplCount
        self.predictionTime = predictionTime
    }
}
