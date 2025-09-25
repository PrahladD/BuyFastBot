//
//  DashboardData.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import Foundation

struct DashboardStats {
    let totalSavings: Double
    let monthlySpending: Double
    let totalTransactions: Int
    let averageOrderValue: Double
}

struct TransactionData {
    let month: String
    let amount: Double
    let savings: Double
}

struct RecentActivity {
    let id: UUID = UUID()
    let title: String
    let amount: Double
    let savings: Double
    let date: Date
    let type: ActivityType
}

enum ActivityType {
    case purchase
    case saving
    case cashback
    
    var icon: String {
        switch self {
        case .purchase:
            return "bag.fill"
        case .saving:
            return "dollarsign.circle.fill"
        case .cashback:
            return "arrow.down.circle.fill"
        }
    }
}

// Sample data for dashboard
extension DashboardStats {
    static let sample = DashboardStats(
        totalSavings: 1248.50,
        monthlySpending: 3420.75,
        totalTransactions: 127,
        averageOrderValue: 26.93
    )
}

extension TransactionData {
    static let sampleData: [TransactionData] = [
        TransactionData(month: "Jan", amount: 2800, savings: 280),
        TransactionData(month: "Feb", amount: 3200, savings: 320),
        TransactionData(month: "Mar", amount: 2950, savings: 295),
        TransactionData(month: "Apr", amount: 3600, savings: 360),
        TransactionData(month: "May", amount: 3420, savings: 342),
        TransactionData(month: "Jun", amount: 4100, savings: 410)
    ]
}

extension RecentActivity {
    static let sampleData: [RecentActivity] = [
        RecentActivity(title: "Amazon Purchase", amount: 89.99, savings: 12.50, date: Date().addingTimeInterval(-3600), type: .purchase),
        RecentActivity(title: "Cashback Earned", amount: 15.00, savings: 15.00, date: Date().addingTimeInterval(-7200), type: .cashback),
        RecentActivity(title: "Grocery Shopping", amount: 156.78, savings: 23.40, date: Date().addingTimeInterval(-86400), type: .purchase),
        RecentActivity(title: "Deal Alert Saved", amount: 0, savings: 45.00, date: Date().addingTimeInterval(-172800), type: .saving)
    ]
}
