import Foundation

enum ExpenseViewModelError: Equatable {
    case loadFailed
    case invalidAmount
    case saveFailed
    case deleteFailed

    var localizedMessage: LocalizedStringResource {
        switch self {
        case .loadFailed: "Pengeluaran belum dapat dimuat. Coba muat ulang."
        case .invalidAmount: "Masukkan jumlah yang lebih besar dari nol."
        case .saveFailed: "Transaksi belum dapat disimpan. Coba lagi."
        case .deleteFailed: "Transaksi belum dapat dihapus. Coba lagi."
        }
    }
}