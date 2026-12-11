import SwiftUI

struct ExpenseFormView: View {
    @Environment(\.dismiss) private var dismiss

    let expense: Expense?
    let viewModel: ExpenseViewModel

    @State private var amountText: String
    @State private var date: Date
    @State private var category: ExpenseCategory
    @State private var note: String

    init(expense: Expense?, viewModel: ExpenseViewModel) {
        self.expense = expense
        self.viewModel = viewModel
        _amountText = State(initialValue: expense.map { String($0.amount) } ?? "")
        _date = State(initialValue: expense?.date ?? viewModel.selectedDate)
        _category = State(initialValue: expense.map { ExpenseCategory.from($0.category) } ?? .food)
        _note = State(initialValue: expense?.note ?? "")
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Jumlah") {
                    HStack(spacing: 8) {
                        Text("Rp")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(.secondary)
                        TextField("0", text: $amountText)
                            .font(.title2.weight(.bold))
                            .keyboardType(.numberPad)
                            .accessibilityLabel("Jumlah pengeluaran dalam rupiah")
                    }
                }

                Section("Detail transaksi") {
                    Picker("Kategori", selection: $category) {
                        ForEach(ExpenseCategory.allCases) { item in
                            Text(item.localizedName).tag(item)
                        }
                    }

                    DatePicker("Tanggal", selection: $date, displayedComponents: .date)

                    TextField("Catatan (opsional)", text: $note, axis: .vertical)
                        .lineLimit(1...3)
                }

                if let error = viewModel.error, error != .loadFailed {
                    Section {
                        Text(error.localizedMessage)
                            .font(.footnote)
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle(expense == nil ? "Pengeluaran baru" : "Ubah pengeluaran")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Batal") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Simpan") { save() }
                        .fontWeight(.semibold)
                        .disabled(amountText.filter(\.isNumber).isEmpty)
                }
            }
        }
        .tint(.green)
    }

    private func save() {
        Task {
            let saved = await viewModel.save(
                amountText: amountText,
                date: date,
                category: category,
                note: note,
                editing: expense
            )
            if saved {
                dismiss()
            }
        }
    }
}