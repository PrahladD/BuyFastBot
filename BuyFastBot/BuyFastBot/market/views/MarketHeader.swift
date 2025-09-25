//
//  MarketHeader.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct MarketHeader: View {
    @State private var searchText = ""
    @State private var showingFilter = false
    
    var body: some View {
        VStack(spacing: 16) {
            // Top Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Marketplace")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Discover amazing deals")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                // Notification & Cart
                HStack(spacing: 12) {
                    Button(action: {
                        // Notifications action
                    }) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color.white.opacity(0.15),
                                            Color.white.opacity(0.05)
                                        ]),
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .frame(width: 44, height: 44)
                            
                            Image(systemName: "bell")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                            
                            // Notification Badge
                            Circle()
                                .fill(Color(hex: "FF0099"))
                                .frame(width: 12, height: 12)
                                .offset(x: 12, y: -12)
                        }
                    }
                    
                    Button(action: {
                        // Cart action
                    }) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color.white.opacity(0.15),
                                            Color.white.opacity(0.05)
                                        ]),
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .frame(width: 44, height: 44)
                            
                            Image(systemName: "cart")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                            
                            // Cart Badge
                            Circle()
                                .fill(Color(hex: "39FF14"))
                                .frame(width: 12, height: 12)
                                .overlay(
                                    Text("3")
                                        .font(.system(size: 8, weight: .bold))
                                        .foregroundColor(.black)
                                )
                                .offset(x: 12, y: -12)
                        }
                    }
                }
            }
            
            // Search Bar
            HStack(spacing: 12) {
                HStack(spacing: 12) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                    
                    TextField("Search products...", text: $searchText)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                        .accentColor(Color(hex: "9D00FF"))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.white.opacity(0.15),
                                    Color.white.opacity(0.05)
                                ]),
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(hex: "F2F2F2").opacity(0.2), lineWidth: 1)
                        )
                )
                
                // Filter Button
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        showingFilter.toggle()
                    }
                }) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: showingFilter ? [
                                            Color(hex: "9D00FF"),
                                            Color(hex: "9D00FF").opacity(0.8)
                                        ] : [
                                            Color.white.opacity(0.15),
                                            Color.white.opacity(0.05)
                                        ]),
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(
                                            showingFilter ? 
                                            Color(hex: "9D00FF").opacity(0.6) :
                                            Color(hex: "F2F2F2").opacity(0.2),
                                            lineWidth: 1
                                        )
                                )
                        )
                }
                .scaleEffect(showingFilter ? 1.1 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.7), value: showingFilter)
            }
            
            // Quick Filters (if filter is shown)
            if showingFilter {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        QuickFilterChip(title: "On Sale", isSelected: true)
                        QuickFilterChip(title: "Free Shipping", isSelected: false)
                        QuickFilterChip(title: "New Arrivals", isSelected: false)
                        QuickFilterChip(title: "Top Rated", isSelected: false)
                        QuickFilterChip(title: "Under $50", isSelected: false)
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.horizontal, -20)
                .transition(.asymmetric(insertion: .move(edge: .top).combined(with: .opacity), removal: .opacity))
            }
        }
    }
}

struct QuickFilterChip: View {
    let title: String
    let isSelected: Bool
    
    var body: some View {
        Text(title)
            .font(.system(size: 12, weight: .semibold))
            .foregroundColor(isSelected ? .white : .white.opacity(0.7))
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                RoundedRectangle(cornerRadius: 16)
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
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                isSelected ?
                                Color.clear :
                                Color(hex: "F2F2F2").opacity(0.2),
                                lineWidth: 1
                            )
                    )
            )
    }
}

#Preview {
    MarketHeader()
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
