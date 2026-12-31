//
//  BankAccount.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation
struct BankAccount: Identifiable, Equatable, Hashable, Sendable {
    let id: UUID
    let type: AccountType
    let maskedNumber: String
    let balance: Double
    let currencySymbol: String

    enum AccountType: String, CaseIterable, Sendable {
        case current = "Current Account"
        case savings = "Savings Account"
        case creditCard = "Credit Card"

        var iconName: String {
            switch self {
            case .current: return "banknote.fill"
            case .savings: return "building.columns.fill"
            case .creditCard: return "creditcard.fill"
            }
        }
    }

    var formattedBalance: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        let numberString = formatter.string(from: NSNumber(value: balance)) ?? String(format: "%.2f", balance)
        return "\(currencySymbol)\(numberString)"
    }

    static let sampleAccounts: [BankAccount] = [
        BankAccount(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000001")!,
            type: .current,
            maskedNumber: "**** 1234",
            balance: 5250.00,
            currencySymbol: "£"
        ),
        BankAccount(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000002")!,
            type: .savings,
            maskedNumber: "**** 5678",
            balance: 12750.00,
            currencySymbol: "£"
        ),
        BankAccount(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000003")!,
            type: .creditCard,
            maskedNumber: "**** 9012",
            balance: 1200.00,
            currencySymbol: "£"
        )
    ]
}
