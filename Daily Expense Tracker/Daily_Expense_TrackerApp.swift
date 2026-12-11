//
//  Daily_Expense_TrackerApp.swift
//  Daily Expense Tracker
//
//  Created by MacBook on 08/12/26.
//

import SwiftUI
import SwiftData

@main
struct Daily_Expense_TrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Expense.self)
        }
    }
}
