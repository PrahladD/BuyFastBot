//
//  MarketData.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import Foundation

struct MarketItem: Identifiable {
    let id: UUID = UUID()
    let name: String
    let originalPrice: Double
    let salePrice: Double
    let imageName: String
    let category: MarketCategory
    let brand: String
    let rating: Double
    let reviews: Int
    let discount: Int
    let isFeatured: Bool
    let isHot: Bool
    let stockCount: Int
    
    var savings: Double {
        return originalPrice - salePrice
    }
    
    var savingsPercentage: Double {
        return (savings / originalPrice) * 100
    }
}

enum MarketCategory: String, CaseIterable, Codable {
    case electronics = "Electronics"
    case clothing = "Clothing"
    case home = "Home & Garden"
    case beauty = "Beauty"
    case sports = "Sports"
    case books = "Books"
    case automotive = "Automotive"
    case toys = "Toys"
    
    var icon: String {
        switch self {
        case .electronics:
            return "iphone"
        case .clothing:
            return "tshirt"
        case .home:
            return "house"
        case .beauty:
            return "sparkles"
        case .sports:
            return "figure.run"
        case .books:
            return "book"
        case .automotive:
            return "car"
        case .toys:
            return "gamecontroller"
        }
    }
    
    var color: String {
        switch self {
        case .electronics:
            return "9D00FF"
        case .clothing:
            return "00FFFF"
        case .home:
            return "39FF14"
        case .beauty:
            return "FF0099"
        case .sports:
            return "FFA500"
        case .books:
            return "FFD700"
        case .automotive:
            return "FF4500"
        case .toys:
            return "FF69B4"
        }
    }
}

struct MarketSection {
    let id: UUID = UUID()
    let title: String
    let subtitle: String
    let items: [MarketItem]
    let sectionType: MarketSectionType
}

enum MarketSectionType {
    case featured
    case hotDeals
    case categories
    case newArrivals
    case trending
}

// Sample market data
extension MarketItem {
    static let sampleMarketItems: [MarketItem] = [
        // Featured Items
        MarketItem(
            name: "iPhone 15 Pro Max",
            originalPrice: 1199.99,
            salePrice: 999.99,
            imageName: "iphone",
            category: .electronics,
            brand: "Apple",
            rating: 4.9,
            reviews: 2847,
            discount: 17,
            isFeatured: true,
            isHot: true,
            stockCount: 15
        ),
        MarketItem(
            name: "MacBook Air M3",
            originalPrice: 1299.99,
            salePrice: 1099.99,
            imageName: "laptopcomputer",
            category: .electronics,
            brand: "Apple",
            rating: 4.8,
            reviews: 1923,
            discount: 15,
            isFeatured: true,
            isHot: false,
            stockCount: 8
        ),
        MarketItem(
            name: "AirPods Pro",
            originalPrice: 249.99,
            salePrice: 199.99,
            imageName: "airpods",
            category: .electronics,
            brand: "Apple",
            rating: 4.7,
            reviews: 3421,
            discount: 20,
            isFeatured: true,
            isHot: true,
            stockCount: 32
        ),
        
        // Hot Deals
        MarketItem(
            name: "Nike Air Max 270",
            originalPrice: 149.99,
            salePrice: 89.99,
            imageName: "figure.run",
            category: .sports,
            brand: "Nike",
            rating: 4.6,
            reviews: 892,
            discount: 40,
            isFeatured: false,
            isHot: true,
            stockCount: 24
        ),
        MarketItem(
            name: "Smart Coffee Maker",
            originalPrice: 199.99,
            salePrice: 129.99,
            imageName: "cup.and.saucer",
            category: .home,
            brand: "Keurig",
            rating: 4.4,
            reviews: 567,
            discount: 35,
            isFeatured: false,
            isHot: true,
            stockCount: 12
        ),
        MarketItem(
            name: "Wireless Headphones",
            originalPrice: 299.99,
            salePrice: 179.99,
            imageName: "headphones",
            category: .electronics,
            brand: "Sony",
            rating: 4.7,
            reviews: 1456,
            discount: 40,
            isFeatured: false,
            isHot: true,
            stockCount: 18
        ),
        
        // New Arrivals
        MarketItem(
            name: "Premium Skincare Set",
            originalPrice: 129.99,
            salePrice: 89.99,
            imageName: "sparkles",
            category: .beauty,
            brand: "CeraVe",
            rating: 4.5,
            reviews: 234,
            discount: 31,
            isFeatured: false,
            isHot: false,
            stockCount: 45
        ),
        MarketItem(
            name: "Designer Jacket",
            originalPrice: 199.99,
            salePrice: 149.99,
            imageName: "tshirt",
            category: .clothing,
            brand: "Zara",
            rating: 4.3,
            reviews: 423,
            discount: 25,
            isFeatured: false,
            isHot: false,
            stockCount: 22
        ),
        MarketItem(
            name: "Smart Home Hub",
            originalPrice: 179.99,
            salePrice: 129.99,
            imageName: "homekit",
            category: .home,
            brand: "Amazon",
            rating: 4.6,
            reviews: 789,
            discount: 28,
            isFeatured: false,
            isHot: false,
            stockCount: 16
        ),
        
        // Trending Items
        MarketItem(
            name: "Gaming Controller",
            originalPrice: 69.99,
            salePrice: 49.99,
            imageName: "gamecontroller",
            category: .toys,
            brand: "PlayStation",
            rating: 4.8,
            reviews: 1234,
            discount: 29,
            isFeatured: false,
            isHot: false,
            stockCount: 35
        ),
        MarketItem(
            name: "Bestseller Novel",
            originalPrice: 24.99,
            salePrice: 14.99,
            imageName: "book",
            category: .books,
            brand: "Penguin",
            rating: 4.9,
            reviews: 567,
            discount: 40,
            isFeatured: false,
            isHot: false,
            stockCount: 78
        ),
        MarketItem(
            name: "Car Phone Mount",
            originalPrice: 39.99,
            salePrice: 24.99,
            imageName: "car",
            category: .automotive,
            brand: "iOttie",
            rating: 4.4,
            reviews: 345,
            discount: 38,
            isFeatured: false,
            isHot: false,
            stockCount: 42
        )
    ]
}

extension MarketSection {
    static let sampleSections: [MarketSection] = [
        MarketSection(
            title: "Featured Products",
            subtitle: "Top picks just for you",
            items: Array(MarketItem.sampleMarketItems.filter { $0.isFeatured }.prefix(3)),
            sectionType: .featured
        ),
        MarketSection(
            title: "🔥 Hot Deals",
            subtitle: "Limited time offers",
            items: Array(MarketItem.sampleMarketItems.filter { $0.isHot && !$0.isFeatured }.prefix(6)),
            sectionType: .hotDeals
        ),
        MarketSection(
            title: "Categories",
            subtitle: "Shop by category",
            items: [],
            sectionType: .categories
        ),
        MarketSection(
            title: "New Arrivals",
            subtitle: "Fresh products this week",
            items: Array(MarketItem.sampleMarketItems.filter { !$0.isFeatured && !$0.isHot }.prefix(3)),
            sectionType: .newArrivals
        ),
        MarketSection(
            title: "Trending Now",
            subtitle: "What everyone's buying",
            items: Array(MarketItem.sampleMarketItems.suffix(3)),
            sectionType: .trending
        )
    ]
}
