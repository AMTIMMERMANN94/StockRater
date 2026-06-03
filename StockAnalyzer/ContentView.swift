import SwiftUI

struct ContentView: View {
    @State private var stock = Stock()
    @State private var rating: StockRating?
    @State private var showResult = false

    var body: some View {
        NavigationStack {
            InputView(stock: $stock, onAnalyze: {
                rating = StockAnalyzerService.analyze(stock)
                showResult = true
            })
            .navigationDestination(isPresented: $showResult) {
                if let rating {
                    ResultView(stock: stock, rating: rating, onReset: {
                        showResult = false
                    })
                }
            }
        }
    }
}
