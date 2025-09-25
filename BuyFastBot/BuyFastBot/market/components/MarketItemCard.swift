//
//  MarketItemCard.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct MarketItemCard: View {
    let item: MarketItem
    let cardSize: CardSize
    @State private var isPressed = false
    @State private var isFavorited = false
    @State private var watchListManager = WatchListManager.shared
    
    enum CardSize {
        case small, medium, large
        
        var width: CGFloat {
            switch self {
            case .small: return 140
            case .medium: return 160
            case .large: return 180
            }
        }
        
        var height: CGFloat {
            switch self {
            case .small: return 180
            case .medium: return 220
            case .large: return 250
            }
        }
        
        var imageHeight: CGFloat {
            switch self {
            case .small: return 80
            case .medium: return 100
            case .large: return 120
            }
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Product Image Section
            ZStack(alignment: .topTrailing) {
                // Image Background
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: item.category.color).opacity(0.3),
                                Color(hex: item.category.color).opacity(0.1)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: cardSize.imageHeight)
                
                // Product SF Symbol
                Image(systemName: item.imageName)
                    .font(.system(size: cardSize.imageHeight * 0.4, weight: .light))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                // Badges Stack
                VStack(spacing: 4) {
                    // Hot Badge
                    if item.isHot {
                        HStack(spacing: 2) {
                            Image(systemName: "flame.fill")
                                .font(.system(size: 8))
                            Text("HOT")
                                .font(.system(size: 7, weight: .bold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color(hex: "FF0099"))
                        )
                    }
                    
                    // Discount Badge
                    if item.discount > 0 {
                        Text("-\(item.discount)%")
                            .font(.system(size: 8, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(Color(hex: "39FF14"))
                            )
                    }
                }
                .padding(6)
                
                // Action Buttons Stack
                VStack(spacing: 6) {
                    // Watch List Button
                    Button(action: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                            if watchListManager.isWatched(item.id) {
                                watchListManager.removeFromWatchList(item.id)
                            } else {
                                watchListManager.addToWatchList(item)
                            }
                        }
                    }) {
                        Image(systemName: watchListManager.isWatched(item.id) ? "eye.fill" : "eye")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(watchListManager.isWatched(item.id) ? Color(hex: "00FFFF") : .white.opacity(0.7))
                            .frame(width: 24, height: 24)
                            .background(
                                Circle()
                                    .fill(Color.black.opacity(0.3))
                                    .blur(radius: 2)
                            )
                    }
                    
                    // Favorite Button
                    Button(action: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                            isFavorited.toggle()
                        }
                    }) {
                        Image(systemName: isFavorited ? "heart.fill" : "heart")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(isFavorited ? Color(hex: "FF0099") : .white.opacity(0.7))
                            .frame(width: 24, height: 24)
                            .background(
                                Circle()
                                    .fill(Color.black.opacity(0.3))
                                    .blur(radius: 2)
                            )
                    }
                }
                .offset(x: -6, y: 6)
            }
            
            // Product Info Section
            VStack(alignment: .leading, spacing: 4) {
                // Brand & Stock
                HStack {
                    Text(item.brand)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(Color(hex: "00FFFF"))
                    
                    Spacer()
                    
                    if item.stockCount < 20 {
                        Text("\(item.stockCount) left")
                            .font(.system(size: 8, weight: .medium))
                            .foregroundColor(Color(hex: "FF0099"))
                    }
                }
                
                // Product Name
                Text(item.name)
                    .font(.system(size: cardSize == .small ? 12 : 13, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                // Rating & Reviews
                HStack(spacing: 4) {
                    HStack(spacing: 2) {
                        ForEach(0..<5) { index in
                            Image(systemName: index < Int(item.rating) ? "star.fill" : "star")
                                .font(.system(size: 8))
                                .foregroundColor(Color(hex: "FFD700"))
                        }
                    }
                    
                    Text("(\(item.reviews))")
                        .font(.system(size: 8, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                    
                    Spacer()
                }
                
                // Pricing
                VStack(alignment: .leading, spacing: 2) {
                    HStack(alignment: .bottom, spacing: 4) {
                        Text("$\(item.salePrice, specifier: "%.2f")")
                            .font(.system(size: cardSize == .small ? 14 : 16, weight: .bold))
                            .foregroundColor(.white)
                        
                        if item.originalPrice > item.salePrice {
                            Text("$\(item.originalPrice, specifier: "%.2f")")
                                .font(.system(size: 10, weight: .medium))
                                .foregroundColor(.white.opacity(0.5))
                                .strikethrough()
                        }
                    }
                    
                    if item.savings > 0 {
                        Text("Save $\(item.savings, specifier: "%.2f")")
                            .font(.system(size: 9, weight: .semibold))
                            .foregroundColor(Color(hex: "39FF14"))
                    }
                }
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 8)
        }
        .frame(width: cardSize.width, height: cardSize.height)
        .background(
            RoundedRectangle(cornerRadius: 16)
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
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color(hex: "F2F2F2").opacity(0.2), lineWidth: 1)
                )
        )
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .shadow(
            color: Color(hex: item.category.color).opacity(isPressed ? 0.4 : 0.2),
            radius: isPressed ? 12 : 8,
            x: 0,
            y: 4
        )
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = false
                }
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isFavorited)
    }
}

#Preview {
    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 2), spacing: 16) {
        ForEach(Array(MarketItem.sampleMarketItems.prefix(4))) { item in
            MarketItemCard(item: item, cardSize: .medium)
        }
    }
    .padding()
    .background(Color(hex: "0A0A23"))
}
