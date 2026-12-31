//
//  LoginViewModel.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation
import Observation

@Observable
final class LoginViewModel {

    var username: String = ""
    var password: String = ""
    var errorMessage: String?
    var onLoginSuccess: () -> Void
    
    private let authService: AuthServiceProtocol
   

    init(
        authService: AuthServiceProtocol = MockAuthService(),
        onLoginSuccess: @escaping () -> Void = {}
    ) {
        self.authService = authService
        self.onLoginSuccess = onLoginSuccess
    }

    @MainActor
    func login() async {
        errorMessage = nil
        do {
            try await authService.login(
                username: username,
                password: password
            )
            onLoginSuccess()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
