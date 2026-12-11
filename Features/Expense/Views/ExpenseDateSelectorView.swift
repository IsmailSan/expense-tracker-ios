import SwiftUI

struct ExpenseDateSelectorView: View {
    @Binding var selectedDate: Date

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(Calendar.current.isDateInToday(selectedDate) ? "RINGKASAN HARI INI" : "RINGKASAN TANGGAL")
                    .font(.caption2.weight(.bold))
                    .tracking(1.2)
                    .foregroundStyle(.secondary)
                Text(selectedDate, format: .dateTime.weekday(.wide).day().month(.wide))
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
            }

            Spacer()

            DatePicker("Pilih tanggal", selection: $selectedDate, displayedComponents: .date)
                .labelsHidden()
                .accessibilityLabel("Pilih tanggal ringkasan")
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}