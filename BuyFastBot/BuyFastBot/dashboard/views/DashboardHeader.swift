//
//  DashboardHeader.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct DashboardHeader: View {
    let stats: DashboardStats
    @State private var animateStats = false
    
    private let currentTime = Date()
    
    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: currentTime)
        switch hour {
        case 6..<12:
            return "Good Morning"
        case 12..<17:
            return "Good Afternoon"
        case 17..<22:
            return "Good Evening"
        default:
            return "Good Night"
        }
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // Greeting Section
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(greeting)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white.opacity(0.8))
                        
                        Text("Ready to save more?")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                    }
                    
                    Spacer()
                    
                    // Profile/Settings Button
                    Button(action: {
                        // Profile action
                    }) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color(hex: "9D00FF"),
                                            Color(hex: "00FFFF")
                                        ]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 44, height: 44)
                            
                            Image(systemName: "person.fill")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white)
                        }
                        .shadow(color: Color(hex: "9D00FF").opacity(0.4), radius: 8, x: 0, y: 4)
                    }
                }
            }
            
            // Stats Grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 2), spacing: 16) {
                StatCard(
                    title: "Total Savings",
                    value: "$\(Int(stats.totalSavings))",
                    icon: "dollarsign.circle.fill",
                    gradientColors: [Color(hex: "39FF14"), Color(hex: "00FFFF")]
                )
                .opacity(animateStats ? 1 : 0)
                .offset(y: animateStats ? 0 : 20)
                .animation(.easeOut(duration: 0.6).delay(0.1), value: animateStats)
                
                StatCard(
                    title: "Monthly Spending",
                    value: "$\(Int(stats.monthlySpending))",
                    icon: "creditcard.fill",
                    gradientColors: [Color(hex: "9D00FF"), Color(hex: "FF0099")]
                )
                .opacity(animateStats ? 1 : 0)
                .offset(y: animateStats ? 0 : 20)
                .animation(.easeOut(duration: 0.6).delay(0.2), value: animateStats)
                
                StatCard(
                    title: "Transactions",
                    value: "\(stats.totalTransactions)",
                    icon: "list.bullet.circle.fill",
                    gradientColors: [Color(hex: "00FFFF"), Color(hex: "9D00FF")]
                )
                .opacity(animateStats ? 1 : 0)
                .offset(y: animateStats ? 0 : 20)
                .animation(.easeOut(duration: 0.6).delay(0.3), value: animateStats)
                
                StatCard(
                    title: "Avg Order",
                    value: "$\(Int(stats.averageOrderValue))",
                    icon: "chart.line.uptrend.xyaxis.circle.fill",
                    gradientColors: [Color(hex: "FF0099"), Color(hex: "39FF14")]
                )
                .opacity(animateStats ? 1 : 0)
                .offset(y: animateStats ? 0 : 20)
                .animation(.easeOut(duration: 0.6).delay(0.4), value: animateStats)
            }
        }
        .onAppear {
            animateStats = true
        }
    }
}

#Preview {
    DashboardHeader(stats: DashboardStats.sample)
        .padding()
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
