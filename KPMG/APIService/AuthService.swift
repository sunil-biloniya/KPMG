//
//  AuthService.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation

protocol AuthServiceProtocol {
    func login(username: String, password: String) async throws
}

enum AuthError: LocalizedError {

    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername:
            return "Please enter username."

        case .emptyPassword:
            return "Please enter password."

        case .invalidCredentials:
            return "Invalid username or password."
        }
    }
}

import Foundation

struct MockAuthService: AuthServiceProtocol {

    private let validUsername = "testuser"
    private let validPassword = "Password123"

    func login(username: String, password: String) async throws {

        let trimmedUsername = username.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedUsername.isEmpty else {
            throw AuthError.emptyUsername
        }

        guard !password.isEmpty else {
            throw AuthError.emptyPassword
        }

        guard trimmedUsername == validUsername &&
              password == validPassword else {
            throw AuthError.invalidCredentials
        }
    }
}
