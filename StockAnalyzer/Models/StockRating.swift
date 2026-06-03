import Foundation

enum RatingLevel: String {
    case strongBuy = "Stærkt Køb"
    case buy = "Køb"
    case hold = "Hold"
    case sell = "Sælg"
    case strongSell = "Stærkt Sælg"

    var color: String {
        switch self {
        case .strongBuy: return "green"
        case .buy: return "mint"
        case .hold: return "yellow"
        case .sell: return "orange"
        case .strongSell: return "red"
        }
    }

    var emoji: String {
        switch self {
        case .strongBuy: return "🟢"
        case .buy: return "🟩"
        case .hold: return "🟡"
        case .sell: return "🟠"
        case .strongSell: return "🔴"
        }
    }
}

struct MetricScore {
    let name: String
    let value: String
    let score: Double
    let comment: String
}

struct StockRating {
    let level: RatingLevel
    let totalScore: Double
    let metricScores: [MetricScore]
    let summary: String
}
