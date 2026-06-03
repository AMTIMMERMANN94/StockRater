import SwiftUI

struct InputView: View {
    @Binding var stock: Stock
    let onAnalyze: () -> Void

    var body: some View {
        Form {
            Section("Aktie") {
                TextField("Navn (fx Apple)", text: $stock.name)
                TextField("Ticker (fx AAPL)", text: $stock.ticker)
                    .textInputAutocapitalization(.characters)
            }

            Section("Værdiansættelse") {
                MetricField("P/E Ratio", placeholder: "fx 18.5", value: $stock.peRatio)
                MetricField("P/B Ratio", placeholder: "fx 3.2", value: $stock.pbRatio)
                MetricField("P/S Ratio", placeholder: "fx 5.1", value: $stock.psRatio)
                MetricField("EV/EBITDA", placeholder: "fx 12.0", value: $stock.evEbitda)
            }

            Section("Rentabilitet") {
                MetricField("ROE (%)", placeholder: "fx 20.0", value: $stock.returnOnEquity)
                MetricField("Nettomargin (%)", placeholder: "fx 15.0", value: $stock.netProfitMargin)
                MetricField("Driftsmargin (%)", placeholder: "fx 18.0", value: $stock.operatingMargin)
            }

            Section("Vækst") {
                MetricField("Omsætningsvækst (%)", placeholder: "fx 12.0", value: $stock.revenueGrowth)
                MetricField("Indtjeningsvækst (%)", placeholder: "fx 15.0", value: $stock.earningsGrowth)
            }

            Section("Finansiel sundhed") {
                MetricField("Gæld/Egenkapital", placeholder: "fx 0.5", value: $stock.debtToEquity)
                MetricField("Current Ratio", placeholder: "fx 1.8", value: $stock.currentRatio)
            }

            Section("Udbytte") {
                MetricField("Udbytteafkast (%)", placeholder: "fx 2.5 (0 hvis ingen)", value: $stock.dividendYield)
            }

            Section {
                Button(action: onAnalyze) {
                    HStack {
                        Spacer()
                        Text("Analyser aktie")
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                        Spacer()
                    }
                    .padding(.vertical, 6)
                }
                .listRowBackground(Color.accentColor)
            }
        }
        .navigationTitle("Aktieanalyse")
        .keyboardType(.decimalPad)
    }
}

private struct MetricField: View {
    let label: String
    let placeholder: String
    @Binding var value: String

    init(_ label: String, placeholder: String, value: Binding<String>) {
        self.label = label
        self.placeholder = placeholder
        self._value = value
    }

    var body: some View {
        HStack {
            Text(label)
                .foregroundStyle(.primary)
            Spacer()
            TextField(placeholder, text: $value)
                .multilineTextAlignment(.trailing)
                .keyboardType(.decimalPad)
                .frame(width: 120)
                .foregroundStyle(.secondary)
        }
    }
}
