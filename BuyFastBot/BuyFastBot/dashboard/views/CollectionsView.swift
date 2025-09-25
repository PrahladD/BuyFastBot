//
//  CollectionsView.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct CollectionsView: View {
    let collections: [PurchaseCollection]
    @State private var selectedCollection = 0
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("My Collections")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Your purchased products")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                Button(action: {
                    // View all collections action
                }) {
                    Text("View All")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(hex: "00FFFF"))
                }
            }
            
            // Collection Tabs
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(Array(collections.enumerated()), id: \.offset) { index, collection in
                        CollectionTab(
                            collection: collection,
                            isSelected: selectedCollection == index
                        ) {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                selectedCollection = index
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
            }
            .padding(.horizontal, -20)
            
            // Selected Collection Products
            if selectedCollection < collections.count {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 2), spacing: 16) {
                    ForEach(collections[selectedCollection].products) { product in
                        ProductCard(product: product)
                    }
                }
                .animation(.easeInOut(duration: 0.3), value: selectedCollection)
            }
        }
    }
}

struct CollectionTab: View {
    let collection: PurchaseCollection
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                // Collection Icon
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: isSelected ? [
                                    Color(hex: "9D00FF"),
                                    Color(hex: "00FFFF")
                                ] : [
                                    Color.white.opacity(0.1),
                                    Color.white.opacity(0.05)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 50, height: 50)
                    
                    Image(systemName: "bag.fill")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(isSelected ? .white : .white.opacity(0.6))
                }
                
                // Collection Info
                VStack(spacing: 2) {
                    Text(collection.month)
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(isSelected ? Color(hex: "00FFFF") : .white.opacity(0.8))
                    
                    Text("$\(Int(collection.totalSavings))")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundColor(isSelected ? Color(hex: "39FF14") : .white.opacity(0.6))
                    
                    Text("\(collection.products.count) items")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(.white.opacity(0.5))
                }
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.white.opacity(isSelected ? 0.15 : 0.08),
                                Color.white.opacity(isSelected ? 0.1 : 0.03)
                            ]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                isSelected ? 
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color(hex: "9D00FF").opacity(0.6),
                                        Color(hex: "00FFFF").opacity(0.6)
                                    ]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                ) :
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.clear]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                ),
                                lineWidth: 1
                            )
                    )
            )
            .scaleEffect(isSelected ? 1.05 : 1.0)
            .shadow(
                color: isSelected ? Color(hex: "9D00FF").opacity(0.3) : Color.clear,
                radius: 8,
                x: 0,
                y: 4
            )
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
    }
}

#Preview {
    CollectionsView(collections: PurchaseCollection.sampleCollections)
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
