import Foundation
import SwiftData

@MainActor
final class SwiftDataExpenseDatabaseService: ExpenseDatabaseService {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchExpenses() async throws -> [Expense] {
        let descriptor = FetchDescriptor<Expense>(
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        return try modelContext.fetch(descriptor)
    }

    func insert(_ expense: Expense) async throws {
        modelContext.insert(expense)
        try modelContext.save()
    }

    func saveChanges() async throws {
        try modelContext.save()
    }

    func delete(_ expense: Expense) async throws {
        modelContext.delete(expense)
        try modelContext.save()
    }
}