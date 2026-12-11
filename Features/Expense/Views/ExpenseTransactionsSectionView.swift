import SwiftUI

struct ExpenseTransactionsSectionView: View {
    let expenses: [Expense]
    let isToday: Bool
    let onEdit: (Expense) -> Void
    let onDelete: (Expense) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .firstTextBaseline) {
                Text("Transaksi")
                    .font(.title3.weight(.bold))
                Spacer()
                Text("\(expenses.count) catatan")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if expenses.isEmpty {
                EmptyExpensesView(isToday: isToday)
            } else {
                VStack(spacing: 0) {
                    ForEach(expenses) { expense in
                        VStack(spacing: 0) {
                            ExpenseRowView(
                                expense: expense,
                                onEdit: { onEdit(expense) },
                                onDelete: { onDelete(expense) }
                            )

                            if expense.id != expenses.last?.id {
                                Divider().padding(.leading, 68)
                            }
                        }
                    }
                }
                .padding(.horizontal, 14)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
            }
        }
    }
}