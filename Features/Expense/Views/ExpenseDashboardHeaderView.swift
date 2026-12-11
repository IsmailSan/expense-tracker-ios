import SwiftUI

struct ExpenseDashboardHeaderView: View {
    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 6) {
                Text("DOMPET HARIAN")
                    .font(.caption.weight(.bold))
                    .tracking(1.8)
                    .foregroundStyle(.secondary)
                Text("Pengeluaran")
                    .font(.largeTitle.weight(.bold))
                Text("Catat dengan ringan, pantau dengan tenang.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 8)

            Image(systemName: "leaf.fill")
                .font(.title3.weight(.semibold))
                .foregroundStyle(.green)
                .frame(width: 48, height: 48)
                .background(.green.opacity(0.13), in: RoundedRectangle(cornerRadius: 17, style: .continuous))
                .accessibilityHidden(true)
        }
        .foregroundStyle(.primary)
    }
}