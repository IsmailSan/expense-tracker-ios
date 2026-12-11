import SwiftUI

struct ExpenseSummaryCardView: View {
    @Environment(\.colorScheme) private var colorScheme

    let total: Int
    let transactionCount: Int

    private var cardColor: Color {
        colorScheme == .dark
            ? Color(uiColor: .secondarySystemGroupedBackground)
            : Color(red: 0.08, green: 0.25, blue: 0.17)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            Label("TOTAL PENGELUARAN", systemImage: "chart.pie.fill")
                .font(.caption.weight(.bold))
                .tracking(1.1)
                .foregroundStyle(.white.opacity(0.78))

            VStack(alignment: .leading, spacing: 6) {
                Text(total, format: .currency(code: "IDR"))
                    .font(.system(.largeTitle, design: .rounded, weight: .bold))
                    .minimumScaleFactor(0.75)
                    .lineLimit(1)
                Text("\(transactionCount) transaksi tercatat")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.78))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(22)
        .foregroundStyle(.white)
        .background(cardColor, in: RoundedRectangle(cornerRadius: 26, style: .continuous))
    }
}