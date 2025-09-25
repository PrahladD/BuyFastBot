//
//  MarketTabView.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct MarketTabView: View {
    @State private var refreshTrigger = false
    @State private var animateContent = false
    
    // Sample data - in real app this would come from view model
    private let marketSections = MarketSection.sampleSections
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 24) {
                // Market Header
                MarketHeader()
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .opacity(animateContent ? 1 : 0)
                    .offset(y: animateContent ? 0 : -20)
                    .animation(.easeOut(duration: 0.6).delay(0.1), value: animateContent)
                
                // Market Sections
                ForEach(Array(marketSections.enumerated()), id: \.offset) { index, section in
                    MarketSectionView(section: section)
                        .padding(.horizontal, 20)
                        .opacity(animateContent ? 1 : 0)
                        .offset(y: animateContent ? 0 : 30)
                        .animation(.easeOut(duration: 0.6).delay(Double(index) * 0.1 + 0.3), value: animateContent)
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
        .onAppear {
            withAnimation {
                animateContent = true
            }
        }
    }
}

// Market Section View
struct MarketSectionView: View {
    let section: MarketSection
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section Header
            SectionHeader(
                title: section.title,
                subtitle: section.subtitle,
                showViewAll: section.sectionType != .categories
            ) {
                // View all action for each section
                print("View all \(section.title)")
            }
            
            // Section Content
            switch section.sectionType {
            case .featured:
                FeaturedSection(items: section.items)
            case .hotDeals:
                HotDealsSection(items: section.items)
            case .categories:
                CategoriesSection()
            case .newArrivals:
                NewArrivalsSection(items: section.items)
            case .trending:
                TrendingSection(items: section.items)
            }
        }
    }
}

// Featured Section
struct FeaturedSection: View {
    let items: [MarketItem]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(items) { item in
                    MarketItemCard(item: item, cardSize: .large)
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.horizontal, -20)
    }
}

// Hot Deals Section
struct HotDealsSection: View {
    let items: [MarketItem]
    
    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 2), spacing: 16) {
            ForEach(items) { item in
                MarketItemCard(item: item, cardSize: .medium)
            }
        }
    }
}

// Categories Section
struct CategoriesSection: View {
    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 16) {
            ForEach(MarketCategory.allCases, id: \.self) { category in
                CategoryCard(category: category)
            }
        }
    }
}

// New Arrivals Section
struct NewArrivalsSection: View {
    let items: [MarketItem]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(items) { item in
                    MarketItemCard(item: item, cardSize: .medium)
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.horizontal, -20)
    }
}

// Trending Section
struct TrendingSection: View {
    let items: [MarketItem]
    
    var body: some View {
        LazyVStack(spacing: 12) {
            ForEach(items) { item in
                TrendingItemRow(item: item)
            }
        }
    }
}

// Trending Item Row
struct TrendingItemRow: View {
    let item: MarketItem
    @State private var isPressed = false
    @State private var watchListManager = WatchListManager.shared
    
    var body: some View {
        HStack(spacing: 12) {
            // Product Image
            ZStack {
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
                    .frame(width: 60, height: 60)
                
                Image(systemName: item.imageName)
                    .font(.system(size: 24, weight: .light))
                    .foregroundColor(.white)
            }
            
            // Product Info
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(1)
                
                Text(item.brand)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(hex: "00FFFF"))
                
                HStack {
                    Text("$\(item.salePrice, specifier: "%.2f")")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                    
                    if item.originalPrice > item.salePrice {
                        Text("$\(item.originalPrice, specifier: "%.2f")")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(.white.opacity(0.5))
                            .strikethrough()
                    }
                }
            }
            
            Spacer()
            
                    // Rating & Action Buttons
                    VStack(spacing: 8) {
                        HStack(spacing: 2) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 10))
                                .foregroundColor(Color(hex: "FFD700"))
                            Text("\(item.rating, specifier: "%.1f")")
                                .font(.system(size: 10, weight: .semibold))
                                .foregroundColor(.white.opacity(0.8))
                        }
                        
                        HStack(spacing: 8) {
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
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(watchListManager.isWatched(item.id) ? Color(hex: "00FFFF") : .white.opacity(0.7))
                                    .frame(width: 24, height: 24)
                                    .background(
                                        Circle()
                                            .fill(Color.white.opacity(0.1))
                                            .overlay(
                                                Circle()
                                                    .stroke(watchListManager.isWatched(item.id) ? Color(hex: "00FFFF") : Color.white.opacity(0.3), lineWidth: 1)
                                            )
                                    )
                            }
                            
                            // Add to Cart Button
                            Button(action: {
                                // Add to cart action
                            }) {
                                Image(systemName: "plus")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(.white)
                                    .frame(width: 28, height: 28)
                                    .background(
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
                                    )
                                    .shadow(color: Color(hex: "9D00FF").opacity(0.4), radius: 4, x: 0, y: 2)
                            }
                        }
                    }
        }
        .padding(12)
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
        .scaleEffect(isPressed ? 0.98 : 1.0)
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
    }
}

#Preview {
    MarketTabView()
}