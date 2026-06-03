import Foundation

struct StockAnalyzerService {

    static func analyze(_ stock: Stock) -> StockRating {
        var scores: [MetricScore] = []

        // P/E Ratio (lower is better for value)
        if let pe = Double(stock.peRatio), pe > 0 {
            let score: Double
            let comment: String
            switch pe {
            case ..<10:  score = 1.0; comment = "Meget lav — potentielt undervurderet"
            case 10..<15: score = 0.85; comment = "Lav — attraktiv værdiansættelse"
            case 15..<20: score = 0.7; comment = "Rimelig — markedsgennemsnit"
            case 20..<30: score = 0.5; comment = "Høj — kræver stærk vækst"
            case 30..<50: score = 0.25; comment = "Meget høj — priset til perfektion"
            default:     score = 0.1; comment = "Ekstrem høj — spekulativ"
            }
            scores.append(MetricScore(name: "P/E Ratio", value: String(format: "%.1f", pe), score: score, comment: comment))
        }

        // P/B Ratio
        if let pb = Double(stock.pbRatio), pb > 0 {
            let score: Double
            let comment: String
            switch pb {
            case ..<1:   score = 1.0; comment = "Under bogværdi — stærk value"
            case 1..<2:  score = 0.85; comment = "Lav — god value"
            case 2..<4:  score = 0.65; comment = "Rimelig"
            case 4..<8:  score = 0.35; comment = "Høj"
            default:     score = 0.15; comment = "Meget høj"
            }
            scores.append(MetricScore(name: "P/B Ratio", value: String(format: "%.1f", pb), score: score, comment: comment))
        }

        // P/S Ratio
        if let ps = Double(stock.psRatio), ps > 0 {
            let score: Double
            let comment: String
            switch ps {
            case ..<1:   score = 1.0; comment = "Meget lav"
            case 1..<3:  score = 0.8; comment = "Lav"
            case 3..<6:  score = 0.55; comment = "Rimelig"
            case 6..<10: score = 0.3; comment = "Høj"
            default:     score = 0.1; comment = "Meget høj"
            }
            scores.append(MetricScore(name: "P/S Ratio", value: String(format: "%.1f", ps), score: score, comment: comment))
        }

        // EV/EBITDA
        if let ev = Double(stock.evEbitda), ev > 0 {
            let score: Double
            let comment: String
            switch ev {
            case ..<8:   score = 1.0; comment = "Meget attraktiv"
            case 8..<12: score = 0.8; comment = "God"
            case 12..<18: score = 0.6; comment = "Rimelig"
            case 18..<25: score = 0.35; comment = "Høj"
            default:     score = 0.15; comment = "Meget høj"
            }
            scores.append(MetricScore(name: "EV/EBITDA", value: String(format: "%.1f", ev), score: score, comment: comment))
        }

        // Return on Equity (%)
        if let roe = Double(stock.returnOnEquity) {
            let score: Double
            let comment: String
            switch roe {
            case 25...: score = 1.0; comment = "Fremragende afkast"
            case 15..<25: score = 0.8; comment = "Godt afkast"
            case 10..<15: score = 0.6; comment = "Acceptabelt"
            case 5..<10: score = 0.35; comment = "Lavt"
            default:    score = 0.1; comment = "Svagt eller negativt"
            }
            scores.append(MetricScore(name: "ROE", value: String(format: "%.1f%%", roe), score: score, comment: comment))
        }

        // Net Profit Margin (%)
        if let npm = Double(stock.netProfitMargin) {
            let score: Double
            let comment: String
            switch npm {
            case 20...: score = 1.0; comment = "Fremragende marginer"
            case 10..<20: score = 0.8; comment = "Gode marginer"
            case 5..<10: score = 0.6; comment = "Acceptable marginer"
            case 0..<5: score = 0.35; comment = "Lave marginer"
            default:    score = 0.0; comment = "Negativt — taber penge"
            }
            scores.append(MetricScore(name: "Nettomargin", value: String(format: "%.1f%%", npm), score: score, comment: comment))
        }

        // Revenue Growth (%)
        if let rg = Double(stock.revenueGrowth) {
            let score: Double
            let comment: String
            switch rg {
            case 20...: score = 1.0; comment = "Stærk vækst"
            case 10..<20: score = 0.8; comment = "God vækst"
            case 5..<10: score = 0.6; comment = "Moderat vækst"
            case 0..<5: score = 0.4; comment = "Lav vækst"
            default:    score = 0.1; comment = "Faldende omsætning"
            }
            scores.append(MetricScore(name: "Omsætningsvækst", value: String(format: "%.1f%%", rg), score: score, comment: comment))
        }

        // Debt to Equity (lower is better)
        if let de = Double(stock.debtToEquity), de >= 0 {
            let score: Double
            let comment: String
            switch de {
            case ..<0.3: score = 1.0; comment = "Meget lav gæld"
            case 0.3..<0.7: score = 0.8; comment = "Lav gæld"
            case 0.7..<1.5: score = 0.6; comment = "Moderat gæld"
            case 1.5..<3: score = 0.3; comment = "Høj gæld"
            default:    score = 0.1; comment = "Meget høj gæld — risiko"
            }
            scores.append(MetricScore(name: "Gæld/Egenkapital", value: String(format: "%.2f", de), score: score, comment: comment))
        }

        // Current Ratio
        if let cr = Double(stock.currentRatio), cr > 0 {
            let score: Double
            let comment: String
            switch cr {
            case 2...:   score = 1.0; comment = "Stærk likviditet"
            case 1.5..<2: score = 0.8; comment = "God likviditet"
            case 1..<1.5: score = 0.6; comment = "Acceptabel"
            case 0.7..<1: score = 0.3; comment = "Stram likviditet"
            default:     score = 0.1; comment = "Svag likviditet"
            }
            scores.append(MetricScore(name: "Current Ratio", value: String(format: "%.2f", cr), score: score, comment: comment))
        }

        // Dividend Yield (%)
        if let dy = Double(stock.dividendYield), dy >= 0 {
            let score: Double
            let comment: String
            switch dy {
            case 4...:   score = 0.9; comment = "Høj udbytte — tjek bæredygtighed"
            case 2..<4:  score = 1.0; comment = "Attraktivt udbytte"
            case 1..<2:  score = 0.75; comment = "Moderat udbytte"
            case 0.01..<1: score = 0.5; comment = "Lavt udbytte"
            default:     score = 0.4; comment = "Ingen udbytte"
            }
            scores.append(MetricScore(name: "Udbytteafkast", value: String(format: "%.1f%%", dy), score: score, comment: comment))
        }

        guard !scores.isEmpty else {
            return StockRating(level: .hold, totalScore: 0.5, metricScores: [], summary: "Ingen nøgletal indtastet.")
        }

        let avg = scores.map { $0.score }.reduce(0, +) / Double(scores.count)

        let level: RatingLevel
        switch avg {
        case 0.8...: level = .strongBuy
        case 0.65..<0.8: level = .buy
        case 0.45..<0.65: level = .hold
        case 0.3..<0.45: level = .sell
        default: level = .strongSell
        }

        let summary = generateSummary(level: level, score: avg, stock: stock)
        return StockRating(level: level, totalScore: avg, metricScores: scores, summary: summary)
    }

    private static func generateSummary(level: RatingLevel, score: Double, stock: Stock) -> String {
        let name = stock.name.isEmpty ? "Aktien" : stock.name
        switch level {
        case .strongBuy:
            return "\(name) viser stærke nøgletal på tværs af alle kategorier. Fremragende kandidat til porteføljen."
        case .buy:
            return "\(name) har gode fundamentale tal og virker attraktivt priset. Værd at overveje."
        case .hold:
            return "\(name) er hverken klart billig eller dyr. Hold øje med udviklingen."
        case .sell:
            return "\(name) viser svage nøgletal eller høj prissætning. Overvej at reducere positionen."
        case .strongSell:
            return "\(name) har markant svage fundamentale tal. Høj risiko for nedgang."
        }
    }
}
