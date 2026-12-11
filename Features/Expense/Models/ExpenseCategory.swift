import Foundation

enum ExpenseCategory: String, CaseIterable, Identifiable, Hashable {
    case food = "Makanan"
    case transport = "Transportasi"
    case shopping = "Belanja"
    case bills = "Tagihan"
    case health = "Kesehatan"
    case other = "Lainnya"

    var id: String { rawValue }

    var localizedName: LocalizedStringResource {
        switch self {
        case .food: "Makanan"
        case .transport: "Transportasi"
        case .shopping: "Belanja"
        case .bills: "Tagihan"
        case .health: "Kesehatan"
        case .other: "Lainnya"
        }
    }

    static func from(_ rawValue: String) -> ExpenseCategory {
        ExpenseCategory(rawValue: rawValue) ?? .other
    }
}