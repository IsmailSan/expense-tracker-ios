import SwiftUI

struct EmptyExpensesView: View {
    let isToday: Bool

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "tray")
                .font(.title2.weight(.medium))
                .foregroundStyle(.green)
                .frame(width: 56, height: 56)
                .background(.green.opacity(0.13), in: Circle())
                .accessibilityHidden(true)
            Text(isToday ? "Belum ada pengeluaran hari ini" : "Belum ada transaksi di tanggal ini")
                .font(.headline)
                .multilineTextAlignment(.center)
            Text("Catat transaksi pertamamu untuk melihat ringkasan di sini.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 22)
        .padding(.vertical, 30)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}