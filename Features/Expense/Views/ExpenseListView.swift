import SwiftUI

struct ExpenseListView: View {
    @Bindable var viewModel: ExpenseViewModel
    @State private var editorRoute: ExpenseEditorRoute?

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    ExpenseDashboardHeaderView()
                    ExpenseDateSelectorView(selectedDate: $viewModel.selectedDate)
                    ExpenseSummaryCardView(
                        total: viewModel.dailyTotal,
                        transactionCount: viewModel.selectedDayExpenses.count
                    )
                    ExpenseTransactionsSectionView(
                        expenses: viewModel.selectedDayExpenses,
                        isToday: Calendar.current.isDateInToday(viewModel.selectedDate),
                        onEdit: { editorRoute = .edit($0) },
                        onDelete: { expense in
                            Task { await viewModel.delete(expense) }
                        }
                    )
                }
                .padding(.horizontal, 22)
                .padding(.top, 12)
                .padding(.bottom, 100)
            }

            if viewModel.isLoading {
                ProgressView()
                    .padding()
                    .background(.regularMaterial, in: Capsule())
                    .padding(.bottom, 82)
                    .padding(.trailing, 22)
            }

            Button {
                editorRoute = .add
            } label: {
                Label("Catat pengeluaran", systemImage: "plus")
                    .font(.headline)
                    .padding(.horizontal, 20)
                    .frame(minHeight: 54)
                    .background(.green.opacity(0.22), in: Capsule())
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)
            .padding(.trailing, 22)
            .padding(.bottom, 18)
            .accessibilityHint("Membuka formulir pengeluaran baru")
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .task { await viewModel.load() }
        .sheet(item: $editorRoute) { route in
            ExpenseFormView(expense: route.expense, viewModel: viewModel)
        }
        .alert("Terjadi kesalahan", isPresented: errorIsPresented) {
            Button("OK", role: .cancel) { viewModel.clearError() }
            if viewModel.error == .loadFailed {
                Button("Coba lagi") {
                    Task { await viewModel.load() }
                }
            }
        } message: {
            if let error = viewModel.error {
                Text(error.localizedMessage)
            }
        }
    }

    private var errorIsPresented: Binding<Bool> {
        Binding(
            get: { viewModel.error != nil },
            set: { if !$0 { viewModel.clearError() } }
        )
    }
}