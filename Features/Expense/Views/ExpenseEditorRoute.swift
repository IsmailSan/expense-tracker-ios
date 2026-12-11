import Foundation

enum ExpenseEditorRoute: Identifiable {
    case add
    case edit(Expense)

    var id: String {
        switch self {
        case .add: "add"
        case .edit(let expense): expense.id.uuidString
        }
    }

    var expense: Expense? {
        if case .edit(let expense) = self { expense } else { nil }
    }
}