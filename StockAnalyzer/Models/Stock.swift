import Foundation

struct Stock {
    var name: String = ""
    var ticker: String = ""

    // Valuation
    var peRatio: String = ""
    var pbRatio: String = ""
    var psRatio: String = ""
    var evEbitda: String = ""

    // Profitability
    var returnOnEquity: String = ""
    var netProfitMargin: String = ""
    var operatingMargin: String = ""

    // Growth
    var revenueGrowth: String = ""
    var earningsGrowth: String = ""

    // Financial health
    var debtToEquity: String = ""
    var currentRatio: String = ""
    var freeCashFlow: String = ""

    // Dividend
    var dividendYield: String = ""
}
