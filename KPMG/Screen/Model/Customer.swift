//
//  Customer.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation
struct Customer: Codable, Equatable, Sendable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String?
    let website: String?
}
