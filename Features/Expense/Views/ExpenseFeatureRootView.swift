import SwiftUI
import SwiftData

struct ExpenseFeatureRootView: View {
    let modelContext: ModelContext
    @State private var viewModel: ExpenseViewModel?

    var body: some View {
        Group {
            if let viewModel {
                ExpenseListView(viewModel: viewModel)
            } else {
                ProgressView("Memuat pengeluaran…")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .task {
            guard viewModel == nil else { return }
            let service = SwiftDataExpenseDatabaseService(modelContext: modelContext)
            viewModel = ExpenseViewModel(databaseService: service)
        }
    }
}