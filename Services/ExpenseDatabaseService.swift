import Foundation

@MainActor
protocol ExpenseDatabaseService {
    func fetchExpenses() async throws -> [Expense]
    func insert(_ expense: Expense) async throws
    func saveChanges() async throws
    func delete(_ expense: Expense) async throws
}