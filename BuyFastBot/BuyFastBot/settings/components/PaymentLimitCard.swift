//
//  PaymentLimitCard.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct PaymentLimitCard: View {
    @State private var watchListManager = WatchListManager.shared
    @State private var showingLimitAlert = false
    
    private let minLimit: Double = 50.0
    private let maxLimit: Double = 1000.0
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Section Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Auto Payment Limit")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Set spending limit for watched products")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                // Auto Pay Toggle
                Toggle("", isOn: Binding(
                    get: { watchListManager.isAutoPayEnabled },
                    set: { _ in watchListManager.toggleAutoPayment() }
                ))
                    .toggleStyle(CustomToggleStyle())
                    .scaleEffect(0.9)
            }
            
            if watchListManager.isAutoPayEnabled {
                VStack(spacing: 20) {
                    // Payment Limit Slider
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Payment Limit")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Text("$\(Int(watchListManager.paymentLimit))")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color(hex: "39FF14"))
                        }
                        
                        // Custom Slider
                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                // Track
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color.white.opacity(0.2),
                                                Color.white.opacity(0.1)
                                            ]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .frame(height: 16)
                                
                                // Fill
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(hex: "9D00FF"),
                                                Color(hex: "00FFFF")
                                            ]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .frame(width: CGFloat((watchListManager.paymentLimit - minLimit) / (maxLimit - minLimit)) * geometry.size.width, height: 16)
                                
                                // Thumb
                                Circle()
                                    .fill(Color.white)
                                    .frame(width: 24, height: 24)
                                    .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 2)
                                    .offset(x: CGFloat((watchListManager.paymentLimit - minLimit) / (maxLimit - minLimit)) * (geometry.size.width - 24))
                            }
                        }
                        .frame(height: 24)
                        .gesture(
                            DragGesture()
                                .onChanged { value in
                                    let percentage = min(max(0, value.location.x / UIScreen.main.bounds.width * 0.8), 1)
                                    let newValue = minLimit + percentage * (maxLimit - minLimit)
                                    
                                    withAnimation(.easeInOut(duration: 0.1)) {
                                        watchListManager.updatePaymentLimit(newValue)
                                    }
                                }
                        )
                        
                        // Limit Range Labels
                        HStack {
                            Text("$\(Int(minLimit))")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.white.opacity(0.6))
                            
                            Spacer()
                            
                            Text("$\(Int(maxLimit))")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.white.opacity(0.6))
                        }
                    }
                    
                    // Quick Limit Buttons
                    HStack(spacing: 12) {
                        ForEach([100, 250, 500, 750], id: \.self) { amount in
                            QuickLimitButton(
                                amount: amount,
                                isSelected: Int(watchListManager.paymentLimit) == amount
                            ) {
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                    watchListManager.updatePaymentLimit(Double(amount))
                                }
                            }
                        }
                    }
                    
                    // Watched Products
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "eye.fill")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(Color(hex: "00FFFF"))
                            
                            Text("Watched Products")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Text("\(watchListManager.watchedProducts.count)")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(Color(hex: "39FF14"))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(Color(hex: "39FF14").opacity(0.2))
                                )
                        }
                        
                        ForEach(watchListManager.watchedProducts, id: \.id) { product in
                            WatchedProductRow(product: product) {
                                // Remove product from watch list
                                withAnimation(.easeOut(duration: 0.3)) {
                                    watchListManager.removeFromWatchList(product.id)
                                }
                            }
                        }
                    }
                    
                    // Current Status
                    HStack(spacing: 12) {
                        Circle()
                            .fill(Color(hex: "39FF14"))
                            .frame(width: 8, height: 8)
                        
                        Text("Auto payment is active for products under $\(Int(watchListManager.paymentLimit))")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(.white.opacity(0.8))
                        
                        Spacer()
                    }
                }
                .transition(.asymmetric(insertion: .move(edge: .top).combined(with: .opacity), removal: .opacity))
            }
        }
        .padding(20)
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
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(hex: "9D00FF").opacity(0.6),
                                    Color(hex: "00FFFF").opacity(0.6)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
        )
        .shadow(color: Color(hex: "9D00FF").opacity(0.3), radius: 10, x: 0, y: 5)
        .alert("Payment Limit Updated", isPresented: $showingLimitAlert) {
            Button("OK") { }
        } message: {
            Text("Auto payment limit set to $\(Int(watchListManager.paymentLimit)) for watched products.")
        }
    }
}

// Quick Limit Button
struct QuickLimitButton: View {
    let amount: Int
    let isSelected: Bool
    let action: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = true
            }
            action()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = false
                }
            }
        }) {
            Text("$\(amount)")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(isSelected ? .white : .white.opacity(0.7))
                .frame(minWidth: 60)
                .frame(height: 32)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(
                            isSelected ?
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(hex: "9D00FF"),
                                    Color(hex: "00FFFF")
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            ) :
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
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(
                                    isSelected ?
                                    Color.clear :
                                    Color(hex: "F2F2F2").opacity(0.2),
                                    lineWidth: 1
                                )
                        )
                )
                .scaleEffect(isPressed ? 0.95 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
    }
}

// Watched Product Row
struct WatchedProductRow: View {
    let product: WatchedProduct
    let onRemove: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        HStack(spacing: 12) {
            // Product Icon
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: product.category.color).opacity(0.3),
                                Color(hex: product.category.color).opacity(0.1)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 40, height: 40)
                
                Image(systemName: product.imageName)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
            }
            
            // Product Info
            VStack(alignment: .leading, spacing: 2) {
                Text(product.name)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white)
                    .lineLimit(1)
                
                HStack(spacing: 8) {
                    Text("$\(product.price, specifier: "%.2f")")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(Color(hex: "39FF14"))
                    
                    if product.originalPrice > product.price {
                        Text("$\(product.originalPrice, specifier: "%.2f")")
                            .font(.system(size: 10, weight: .medium))
                            .foregroundColor(.white.opacity(0.5))
                            .strikethrough()
                    }
                }
            }
            
            Spacer()
            
            // Auto Pay Indicator
            if product.price <= WatchListManager.shared.paymentLimit {
                Circle()
                    .fill(Color(hex: "39FF14"))
                    .frame(width: 8, height: 8)
                    .overlay(
                        Circle()
                            .stroke(Color(hex: "39FF14").opacity(0.3), lineWidth: 2)
                            .scaleEffect(1.5)
                    )
            }
            
            // Remove Button
            Button(action: {
                let impactFeedback = UIImpactFeedbackGenerator(style: .light)
                impactFeedback.impactOccurred()
                onRemove()
            }) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.6))
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color(hex: "F2F2F2").opacity(0.1), lineWidth: 1)
                )
        )
    }
}

#Preview {
    PaymentLimitCard()
        .padding()
        .background(Color(hex: "0A0A23"))
}
