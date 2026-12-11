import SwiftUI

struct ExpenseRowView: View {
    let expense: Expense
    let onEdit: () -> Void
    let onDelete: () -> Void

    private var category: ExpenseCategory {
        ExpenseCategory.from(expense.category)
    }

    private var categoryColor: Color {
        switch category {
        case .food: .orange
        case .transport: .blue
        case .shopping: .purple
        case .bills: .yellow
        case .health: .green
        case .other: .secondary
        }
    }

    private var categoryIcon: String {
        switch category {
        case .food: "fork.knife"
        case .transport: "car.fill"
        case .shopping: "bag.fill"
        case .bills: "doc.text.fill"
        case .health: "cross.case.fill"
        case .other: "square.grid.2x2.fill"
        }
    }

    var body: some View {
        HStack(spacing: 13) {
            Image(systemName: categoryIcon)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(categoryColor)
                .frame(width: 46, height: 46)
                .background(categoryColor.opacity(0.12), in: RoundedRectangle(cornerRadius: 15, style: .continuous))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 5) {
                Text(category.localizedName)
                    .font(.subheadline.weight(.semibold))
                Text(expense.note.isEmpty ? expense.date.formatted(date: .omitted, time: .shortened) : expense.note)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 8)

            Text(expense.amount, format: .currency(code: "IDR"))
                .font(.subheadline.weight(.bold))
                .lineLimit(1)
                .minimumScaleFactor(0.8)

            Menu {
                Button("Ubah", systemImage: "pencil", action: onEdit)
                Button("Hapus", systemImage: "trash", role: .destructive, action: onDelete)
            } label: {
                Image(systemName: "ellipsis")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .frame(width: 36, height: 44)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel("Opsi transaksi")
        }
        .foregroundStyle(.primary)
        .padding(.vertical, 14)
        .accessibilityElement(children: .contain)
    }
}