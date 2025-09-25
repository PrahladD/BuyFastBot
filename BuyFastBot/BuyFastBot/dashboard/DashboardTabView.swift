//
//  DashboardTabView.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct DashboardTabView: View {
    @State private var refreshTrigger = false
    
    // Sample data - in real app this would come from view model
    private let dashboardStats = DashboardStats.sample
    private let transactionData = TransactionData.sampleData
    private let recentActivities = RecentActivity.sampleData
    private let productCollections = PurchaseCollection.sampleCollections
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 24) {
                // Dashboard Header with stats
                DashboardHeader(stats: dashboardStats)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                
                // Enhanced Transaction Chart
                VStack(alignment: .leading, spacing: 16) {
                    EnhancedTransactionChart(data: transactionData)
                        .padding(.horizontal, 20)
                }
                
                // Recent Activities Section
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Recent Activity")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white)
                            
                            Text("Your latest transactions and savings")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.white.opacity(0.7))
                        }
                        
                        Spacer()
                        
                        Button(action: {
                            // View all action
                        }) {
                            Text("View All")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(Color(hex: "00FFFF"))
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    LazyVStack(spacing: 12) {
                        ForEach(recentActivities, id: \.id) { activity in
                            RecentActivityCard(activity: activity)
                        }
                    }
                    .padding(.horizontal, 20)
                }
                
                // My Collections Section
                VStack(alignment: .leading, spacing: 16) {
                    CollectionsView(collections: productCollections)
                        .padding(.horizontal, 20)
                }
                
                // Bottom padding for safe area
                Color.clear
                    .frame(height: 20)
            }
        }
        .refreshable {
            // Pull to refresh action
            refreshTrigger.toggle()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hex: "0A0A23"),
                    Color(hex: "9D00FF").opacity(0.8)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }
}

#Preview {
    DashboardTabView()
}