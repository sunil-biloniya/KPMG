//
//  LoginView.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import SwiftUI

struct LoginView: View {
    @Environment(Router.self) private var router
    @State private var viewModel: LoginViewModel

    init(viewModel: LoginViewModel = LoginViewModel()) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 24) {

                VStack(spacing: 8) {

                    Image(systemName: "building.columns.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(.tint)
                        .accessibilityHidden(true)

                    Text(AppStrings.Auth.kWelcome)
                        .font(.title.bold())

                    Text(AppStrings.Auth.kSignInDescription)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 24)

                VStack(spacing: 14) {

                    TextField(
                        AppStrings.Auth.kUsername,
                        text: $viewModel.username
                    )
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textContentType(.username)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .accessibilityLabel(AppStrings.Auth.kUsernameAccessibility)

                    SecureField(
                        AppStrings.Auth.kPassword,
                        text: $viewModel.password
                    )
                    .textContentType(.password)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .accessibilityLabel(AppStrings.Auth.kPasswordAccessibility)
                }

                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .accessibilityLabel(
                            String(
                                format: AppStrings.Auth.kErrorPrefix,
                                errorMessage
                            )
                        )
                }

                Button {
                    Task {
                        await viewModel.login()
                    }
                } label: {
                    Text(AppStrings.Auth.kLogin)
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .accessibilityHint(AppStrings.Auth.kLoginHint)

                Text(AppStrings.Auth.kDemoCredentials)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Spacer()
            }
            .padding(.horizontal, 24)
            .navigationTitle(AppStrings.Auth.kSignIn)
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
            viewModel.onLoginSuccess = {
                UserDefaults.standard.set(true, forKey: "isLoggedIn")
                router.setRoot(.tabbar)
            }
        }
    }
}
