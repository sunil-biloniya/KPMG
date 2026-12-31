//
//  Enums.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation
enum TabBar: String, CaseIterable, Hashable {
    case home = "Home"
    case payments = "Payments"
    case cards = "Cards"
    case profile = "Profile"

    var systemImage: String {
        switch self {
        case .home: return "house.fill"
        case .payments: return "arrow.left.arrow.right"
        case .cards: return "creditcard.fill"
        case .profile: return "person.crop.circle.fill"
        }
    }
}
