//
//  TransactionChart.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct TransactionChart: View {
    let data: [TransactionData]
    @State private var animateChart = false
    
    private let maxValue: Double
    
    init(data: [TransactionData]) {
        self.data = data
        self.maxValue = data.map { max($0.amount, $0.savings) }.max() ?? 1000
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Chart Header
            VStack(alignment: .leading, spacing: 4) {
                Text("Spending vs Savings")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                
                Text("Last 6 months")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            // Chart Legend
            HStack(spacing: 20) {
                HStack(spacing: 8) {
                    Circle()
                        .fill(Color(hex: "9D00FF"))
                        .frame(width: 8, height: 8)
                    Text("Spending")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.8))
                }
                
                HStack(spacing: 8) {
                    Circle()
                        .fill(Color(hex: "00FFFF"))
                        .frame(width: 8, height: 8)
                    Text("Savings")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            
            // Chart Area
            GeometryReader { geometry in
                let chartWidth = geometry.size.width
                let chartHeight = geometry.size.height - 30 // Leave space for labels
                let barWidth = (chartWidth - CGFloat(data.count - 1) * 8) / CGFloat(data.count * 2)
                
                VStack(spacing: 0) {
                    // Chart bars
                    HStack(alignment: .bottom, spacing: 4) {
                        ForEach(Array(data.enumerated()), id: \.offset) { index, item in
                            VStack(spacing: 2) {
                                // Spending bar
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(hex: "9D00FF"),
                                                Color(hex: "9D00FF").opacity(0.7)
                                            ]),
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .frame(
                                        width: barWidth,
                                        height: animateChart ? CGFloat(item.amount / maxValue) * chartHeight : 0
                                    )
                                    .shadow(color: Color(hex: "9D00FF").opacity(0.5), radius: 4, x: 0, y: 2)
                                
                                // Savings bar
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(hex: "00FFFF"),
                                                Color(hex: "00FFFF").opacity(0.7)
                                            ]),
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .frame(
                                        width: barWidth,
                                        height: animateChart ? CGFloat(item.savings / maxValue) * chartHeight : 0
                                    )
                                    .shadow(color: Color(hex: "00FFFF").opacity(0.5), radius: 4, x: 0, y: 2)
                            }
                        }
                    }
                    .frame(height: chartHeight)
                    
                    // Month labels
                    HStack {
                        ForEach(Array(data.enumerated()), id: \.offset) { index, item in
                            Text(item.month)
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(.white.opacity(0.6))
                                .frame(width: barWidth * 2 + 2)
                        }
                    }
                    .padding(.top, 8)
                }
            }
            .frame(height: 180)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.white.opacity(0.1),
                            Color.white.opacity(0.05)
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color(hex: "F2F2F2").opacity(0.2), lineWidth: 1)
                )
        )
        .onAppear {
            withAnimation(.easeInOut(duration: 1.2).delay(0.3)) {
                animateChart = true
            }
        }
    }
}

#Preview {
    TransactionChart(data: TransactionData.sampleData)
        .padding()
        .background(Color(hex: "0A0A23"))
}
