import SwiftUI

struct MetricRowView: View {
    let metric: MetricScore

    private var scoreColor: Color {
        switch metric.score {
        case 0.75...: return .green
        case 0.5..<0.75: return .yellow
        case 0.25..<0.5: return .orange
        default: return .red
        }
    }

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(scoreColor)
                .frame(width: 10, height: 10)

            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text(metric.name)
                        .font(.subheadline)
                        .fontWeight(.medium)
                    Spacer()
                    Text(metric.value)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Text(metric.comment)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
    }
}
