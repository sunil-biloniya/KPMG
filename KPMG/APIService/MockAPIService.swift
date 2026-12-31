//
//  MockAPIService.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation

final class MockAPIService: APIServiceProtocol {
    var shouldFail: Bool
    var error: APIError

    init(shouldFail: Bool = false, error: APIError = .serverError) {
        self.shouldFail = shouldFail
        self.error = error
    }

    func request<T: Decodable>(url: String) async throws -> T {
        if shouldFail {
            throw error
        }

        if let mockList = [Customer.mock] as? T {
            return mockList
        }

        if let mock = Customer.mock as? T {
            return mock
        }

        throw APIError.decodeError
    }
}

extension Customer {
    static let mock = Customer(
        id: 1,
        name: "Sunil Biloniya",
        username: "sunil.b",
        email: "sunil.biloniya@example.com",
        phone: "+91 98765 43210",
        website: "kpmg.com"
    )
}
