import Foundation
import SwiftData

@Model
final class Expense {
    var id: UUID
    var amount: Int
    var date: Date
    var category: String
    var note: String

    init(amount: Int, date: Date, category: String, note: String = "") {
        self.id = UUID()
        self.amount = amount
        self.date = date
        self.category = category
        self.note = note
    }
}