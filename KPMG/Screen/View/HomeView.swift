//
//  HomeView.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import SwiftUI

struct HomeView: View {
    @Environment(Router.self) private var router
    @State private var viewModel : HomeViewModel
    
    @MainActor
    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        List {
            customerSection
            accountsSection
        }
        .listStyle(.insetGrouped)
        .navigationTitle(AppStrings.Home.kTitle)
        .task {
            await viewModel.loadCustomerIfNeeded()
        }
        .refreshable {
            await viewModel.loadCustomer()
        }
    }
}

extension HomeView {
    @ViewBuilder
    private var customerSection: some View {
        Section {
            switch viewModel.state {
            case .idle, .loading:
                HStack(spacing: 12) {
                    ProgressView()
                    Text(AppStrings.Home.loadingCustomer)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 8)

            case .loaded(let customer):
                VStack(alignment: .leading, spacing: 6) {
                    Text(AppStrings.Home.welcome(customer.name))
                        .font(.title3.bold())
                    Text("@\(customer.username)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(customer.email)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 4)

            case .failed(let message):
                VStack(alignment: .leading, spacing: 10) {
                    Label(AppStrings.Home.notLoading, systemImage: "exclamationmark.triangle.fill")
                        .font(.headline)
                        .foregroundStyle(.red)
                    Text(message)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Button(AppStrings.Home.retry) {
                        Task {
                            await viewModel.loadCustomer()
                        }
                    }
                    .buttonStyle(.bordered)
                }
                .padding(.vertical, 4)
            }
        } header: {
            Text(AppStrings.Home.customer)
        }
    }
    
    private var accountsSection: some View {
        Section {
            ForEach(viewModel.accounts) { account in
                Button {
                    router.push(to: .accountDetails(account))
                } label: {
                    HStack(spacing: 14) {
                        Image(systemName: account.type.iconName)
                            .font(.title3)
                            .foregroundStyle(.tint)
                            .frame(width: 32)
                            .accessibilityHidden(true)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(account.type.rawValue)
                                .font(.headline)
                                .foregroundStyle(.primary)
                            Text(account.maskedNumber)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Text(account.formattedBalance)
                            .font(.headline.monospacedDigit())
                            .foregroundStyle(.primary)
                    }
                    .padding(.vertical, 4)
                }
                .accessibilityElement(children: .combine)
            }
        } header: {
            Text(AppStrings.Home.yourAccount)
        }
    }
}
