import SwiftUI

struct ResultView: View {
    let stock: Stock
    let rating: StockRating
    let onReset: () -> Void

    private var ratingColor: Color {
        switch rating.level {
        case .strongBuy: return .green
        case .buy: return Color(red: 0.2, green: 0.8, blue: 0.4)
        case .hold: return .yellow
        case .sell: return .orange
        case .strongSell: return .red
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Score card
                VStack(spacing: 8) {
                    Text(stock.name.isEmpty ? stock.ticker : stock.name)
                        .font(.title2)
                        .fontWeight(.semibold)

                    Text(rating.level.emoji + " " + rating.level.rawValue)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(ratingColor)

                    ProgressView(value: rating.totalScore)
                        .tint(ratingColor)
                        .padding(.horizontal)

                    Text(String(format: "Score: %.0f / 100", rating.totalScore * 100))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal)

                // Summary
                Text(rating.summary)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)

                // Metric breakdown
                VStack(alignment: .leading, spacing: 0) {
                    Text("Nøgletal")
                        .font(.headline)
                        .padding(.horizontal)
                        .padding(.bottom, 8)

                    VStack(spacing: 0) {
                        ForEach(Array(rating.metricScores.enumerated()), id: \.offset) { index, metric in
                            MetricRowView(metric: metric)
                            if index < rating.metricScores.count - 1 {
                                Divider().padding(.leading)
                            }
                        }
                    }
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal)

                // Reset button
                Button(action: onReset) {
                    Text("Analyser ny aktie")
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
            .padding(.top)
        }
        .navigationTitle("Resultat")
        .navigationBarTitleDisplayMode(.inline)
    }
}
