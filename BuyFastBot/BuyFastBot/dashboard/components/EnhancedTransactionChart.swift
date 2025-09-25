//
//  EnhancedTransactionChart.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct EnhancedTransactionChart: View {
    let data: [TransactionData]
    @State private var animateChart = false
    @State private var animateLine = false
    @State private var selectedDataPoint: Int? = nil
    @State private var isLineChart = false
    
    private let maxValue: Double
    
    init(data: [TransactionData]) {
        self.data = data
        self.maxValue = data.map { max($0.amount, $0.savings) }.max() ?? 1000
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Chart Header
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Spending Analytics")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Track your spending vs savings over time")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    
                    Spacer()
                    
                    // Chart Type Toggle
                    HStack(spacing: 8) {
                        ChartTypeButton(title: "Bar", isSelected: !isLineChart) {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                isLineChart = false
                            }
                        }
                        ChartTypeButton(title: "Line", isSelected: isLineChart) {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                isLineChart = true
                            }
                        }
                    }
                }
                
                // Stats Summary
                HStack(spacing: 24) {
                    StatSummary(
                        title: "Total Spent",
                        value: "$\(Int(data.reduce(0) { $0 + $1.amount }))",
                        color: Color(hex: "9D00FF")
                    )
                    
                    StatSummary(
                        title: "Total Saved",
                        value: "$\(Int(data.reduce(0) { $0 + $1.savings }))",
                        color: Color(hex: "39FF14")
                    )
                    
                    StatSummary(
                        title: "Avg Monthly",
                        value: "$\(Int(data.reduce(0) { $0 + $1.amount }) / data.count)",
                        color: Color(hex: "00FFFF")
                    )
                }
            }
            
            // Chart Legend
            HStack(spacing: 24) {
                LegendItem(color: Color(hex: "9D00FF"), label: "Spending")
                LegendItem(color: Color(hex: "00FFFF"), label: "Savings")
                LegendItem(color: Color(hex: "39FF14"), label: "Trend Line")
            }
            
            // Enhanced Chart Area
            GeometryReader { geometry in
                let chartWidth = geometry.size.width
                let chartHeight = geometry.size.height - 40
                let barWidth = (chartWidth - CGFloat(data.count - 1) * 12) / CGFloat(data.count * 2)
                
                ZStack {
                    // Grid Lines
                    GridLines(chartHeight: chartHeight)
                    
                    VStack(spacing: 0) {
                        // Chart bars and line
                        ZStack(alignment: .bottom) {
                            if !isLineChart {
                                // Bar Chart
                                HStack(alignment: .bottom, spacing: 6) {
                                    ForEach(Array(data.enumerated()), id: \.offset) { index, item in
                                        VStack(spacing: 3) {
                                            // Spending bar
                                            BarColumn(
                                                height: animateChart ? CGFloat(item.amount / maxValue) * chartHeight : 0,
                                                width: barWidth,
                                                colors: [Color(hex: "9D00FF"), Color(hex: "9D00FF").opacity(0.7)],
                                                isSelected: selectedDataPoint == index
                                            )
                                            .onTapGesture {
                                                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                                    selectedDataPoint = selectedDataPoint == index ? nil : index
                                                }
                                            }
                                            
                                            // Savings bar
                                            BarColumn(
                                                height: animateChart ? CGFloat(item.savings / maxValue) * chartHeight : 0,
                                                width: barWidth,
                                                colors: [Color(hex: "00FFFF"), Color(hex: "00FFFF").opacity(0.7)],
                                                isSelected: selectedDataPoint == index
                                            )
                                            .onTapGesture {
                                                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                                    selectedDataPoint = selectedDataPoint == index ? nil : index
                                                }
                                            }
                                        }
                                    }
                                }
                                .frame(height: chartHeight)
                                .transition(.asymmetric(insertion: .scale, removal: .opacity))
                            } else {
                                // Line Chart
                                ZStack {
                                    // Spending Line
                                    SpendingLine(
                                        data: data,
                                        chartWidth: chartWidth,
                                        chartHeight: chartHeight,
                                        maxValue: maxValue,
                                        color: Color(hex: "9D00FF"),
                                        dataType: .spending
                                    )
                                    
                                    // Savings Line  
                                    SpendingLine(
                                        data: data,
                                        chartWidth: chartWidth,
                                        chartHeight: chartHeight,
                                        maxValue: maxValue,
                                        color: Color(hex: "00FFFF"),
                                        dataType: .savings
                                    )
                                    
                                    // Data Points
                                    HStack {
                                        ForEach(Array(data.enumerated()), id: \.offset) { index, item in
                                            VStack {
                                                Spacer()
                                                Button(action: {
                                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                                        selectedDataPoint = selectedDataPoint == index ? nil : index
                                                    }
                                                }) {
                                                    Circle()
                                                        .fill(selectedDataPoint == index ? Color(hex: "39FF14") : Color.white)
                                                        .frame(width: 8, height: 8)
                                                        .scaleEffect(selectedDataPoint == index ? 1.5 : 1.0)
                                                }
                                                .offset(y: -CGFloat(item.amount / maxValue) * chartHeight)
                                            }
                                            if index < data.count - 1 {
                                                Spacer()
                                            }
                                        }
                                    }
                                }
                                .frame(height: chartHeight)
                                .transition(.asymmetric(insertion: .scale, removal: .opacity))
                            }
                        }
                        
                        // Month labels
                        HStack {
                            ForEach(Array(data.enumerated()), id: \.offset) { index, item in
                                Text(item.month)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(selectedDataPoint == index ? Color(hex: "00FFFF") : .white.opacity(0.6))
                                    .frame(width: barWidth * 2 + 6)
                                    .onTapGesture {
                                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                            selectedDataPoint = selectedDataPoint == index ? nil : index
                                        }
                                    }
                            }
                        }
                        .padding(.top, 12)
                    }
                    
                    // Data Point Details
                    if let selectedIndex = selectedDataPoint, selectedIndex < data.count {
                        DataPointTooltip(
                            data: data[selectedIndex],
                            geometry: geometry,
                            dataIndex: selectedIndex,
                            totalPoints: data.count
                        )
                    }
                }
            }
            .frame(height: 220)
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.white.opacity(0.12),
                            Color.white.opacity(0.06)
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color(hex: "F2F2F2").opacity(0.2), lineWidth: 1)
                )
        )
        .shadow(
            color: Color(hex: "9D00FF").opacity(0.2),
            radius: 12,
            x: 0,
            y: 6
        )
        .onAppear {
            withAnimation(.easeInOut(duration: 1.2).delay(0.3)) {
                animateChart = true
            }
            withAnimation(.easeInOut(duration: 0.8).delay(1.5)) {
                animateLine = true
            }
        }
    }
}

// Supporting Views
struct ChartTypeButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(isSelected ? .white : .white.opacity(0.6))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isSelected ? Color(hex: "9D00FF").opacity(0.6) : Color.clear)
                )
        }
    }
}

struct StatSummary: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(.white.opacity(0.6))
            Text(value)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(color)
        }
    }
}

struct LegendItem: View {
    let color: Color
    let label: String
    
    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(color)
                .frame(width: 8, height: 8)
            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.white.opacity(0.8))
        }
    }
}

struct BarColumn: View {
    let height: CGFloat
    let width: CGFloat
    let colors: [Color]
    let isSelected: Bool
    
    var body: some View {
        RoundedRectangle(cornerRadius: 4)
            .fill(
                LinearGradient(
                    gradient: Gradient(colors: colors),
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .frame(width: width, height: height)
            .scaleEffect(isSelected ? 1.1 : 1.0)
            .shadow(color: colors[0].opacity(0.6), radius: isSelected ? 6 : 3, x: 0, y: 2)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
    }
}

struct GridLines: View {
    let chartHeight: CGFloat
    
    var body: some View {
        VStack {
            ForEach(0..<5) { index in
                Rectangle()
                    .fill(Color.white.opacity(0.1))
                    .frame(height: 0.5)
                if index < 4 {
                    Spacer()
                }
            }
        }
        .frame(height: chartHeight)
    }
}

struct TrendLine: View {
    let data: [TransactionData]
    let chartWidth: CGFloat
    let chartHeight: CGFloat
    let maxValue: Double
    
    var body: some View {
        Path { path in
            let stepWidth = chartWidth / CGFloat(data.count - 1)
            
            for (index, item) in data.enumerated() {
                let x = CGFloat(index) * stepWidth
                let y = chartHeight - (CGFloat(item.amount / maxValue) * chartHeight)
                
                if index == 0 {
                    path.move(to: CGPoint(x: x, y: y))
                } else {
                    path.addLine(to: CGPoint(x: x, y: y))
                }
            }
        }
        .stroke(
            Color(hex: "39FF14"),
            style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round)
        )
        .shadow(color: Color(hex: "39FF14").opacity(0.5), radius: 4, x: 0, y: 0)
    }
}

struct DataPointTooltip: View {
    let data: TransactionData
    let geometry: GeometryProxy
    let dataIndex: Int
    let totalPoints: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(data.month)
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(.white)
            
            HStack {
                Text("Spent:")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))
                Text("$\(data.amount, specifier: "%.0f")")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(Color(hex: "9D00FF"))
            }
            
            HStack {
                Text("Saved:")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))
                Text("$\(data.savings, specifier: "%.0f")")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(Color(hex: "00FFFF"))
            }
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.black.opacity(0.8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color(hex: "00FFFF").opacity(0.5), lineWidth: 1)
                )
        )
        .position(
            x: (geometry.size.width / CGFloat(totalPoints)) * CGFloat(dataIndex) + 50,
            y: 50
        )
    }
}

enum DataType {
    case spending
    case savings
}

struct SpendingLine: View {
    let data: [TransactionData]
    let chartWidth: CGFloat
    let chartHeight: CGFloat
    let maxValue: Double
    let color: Color
    let dataType: DataType
    
    var body: some View {
        Path { path in
            let stepWidth = chartWidth / CGFloat(data.count - 1)
            
            for (index, item) in data.enumerated() {
                let x = CGFloat(index) * stepWidth
                let value = dataType == .spending ? item.amount : item.savings
                let y = chartHeight - (CGFloat(value / maxValue) * chartHeight)
                
                if index == 0 {
                    path.move(to: CGPoint(x: x, y: y))
                } else {
                    path.addLine(to: CGPoint(x: x, y: y))
                }
            }
        }
        .stroke(
            color,
            style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round)
        )
        .shadow(color: color.opacity(0.5), radius: 4, x: 0, y: 0)
    }
}

#Preview {
    EnhancedTransactionChart(data: TransactionData.sampleData)
        .padding()
        .background(Color(hex: "0A0A23"))
}
