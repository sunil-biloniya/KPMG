//
//  HomeViewModel.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation
@MainActor
@Observable
final class HomeViewModel {
    enum LoadState: Equatable {
        case idle
        case loading
        case loaded(Customer)
        case failed(String)
    }

    var state: LoadState = .idle
    let accounts: [BankAccount] = BankAccount.sampleAccounts

    private let apiService: APIServiceProtocol

    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }

    var customer: Customer? {
        if case .loaded(let customer) = state {
            return customer
        }
        return nil
    }

    func loadCustomerIfNeeded() async {
        if case .loaded = state {
            return
        }
        await loadCustomer()
    }

    func loadCustomer() async {
        state = .loading
        do {
            let customer: [Customer]  = try await apiService.request(url: "https://jsonplaceholder.typicode.com/users")
            guard let customer = customer.first else {
                state = .failed(AppStrings.Home.customerNotFound)
                return
            }
            state = .loaded(customer)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
