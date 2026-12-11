import Foundation
import Observation

@MainActor
@Observable
final class ExpenseViewModel {
    private let databaseService: any ExpenseDatabaseService

    private(set) var expenses: [Expense] = [] {
        didSet { updateDailySummary() }
    }
    var selectedDate = Date() {
        didSet { updateDailySummary() }
    }
    private(set) var selectedDayExpenses: [Expense] = []
    private(set) var dailyTotal = 0
    private(set) var isLoading = false
    private(set) var error: ExpenseViewModelError?

    init(databaseService: any ExpenseDatabaseService) {
        self.databaseService = databaseService
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }

        do {
            expenses = try await databaseService.fetchExpenses()
            error = nil
        } catch {
            self.error = .loadFailed
        }
    }

    func save(
        amountText: String,
        date: Date,
        category: ExpenseCategory,
        note: String,
        editing expense: Expense?
    ) async -> Bool {
        guard let amount = Int(amountText.filter(\.isNumber)), amount > 0 else {
            error = .invalidAmount
            return false
        }

        let cleanedNote = note.trimmingCharacters(in: .whitespacesAndNewlines)

        do {
            if let expense {
                expense.amount = amount
                expense.date = date
                expense.category = category.rawValue
                expense.note = cleanedNote
                try await databaseService.saveChanges()
            } else {
                let newExpense = Expense(
                    amount: amount,
                    date: date,
                    category: category.rawValue,
                    note: cleanedNote
                )
                try await databaseService.insert(newExpense)
            }

            expenses = try await databaseService.fetchExpenses()
            error = nil
            return true
        } catch {
            self.error = .saveFailed
            return false
        }
    }

    func delete(_ expense: Expense) async {
        do {
            try await databaseService.delete(expense)
            expenses = try await databaseService.fetchExpenses()
            error = nil
        } catch {
            self.error = .deleteFailed
        }
    }

    func clearError() {
        error = nil
    }

    private func updateDailySummary() {
        selectedDayExpenses = expenses.filter {
            Calendar.current.isDate($0.date, inSameDayAs: selectedDate)
        }
        dailyTotal = selectedDayExpenses.reduce(0) { $0 + $1.amount }
    }
}