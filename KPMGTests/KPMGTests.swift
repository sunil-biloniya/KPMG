//
//  KPMGTests.swift
//  KPMGTests
//
//  Created by sunil biloniya on 31/12/26.
//

import XCTest
@testable import KPMG

@MainActor
final class KPMGTests: XCTestCase {

    // MARK: - Login Validation Tests

    func testLoginWithValidCredentialsSucceeds() async {
        let viewModel = LoginViewModel()
        viewModel.username = "testuser"
        viewModel.password = "Password123"

        var didSucceed = false
        viewModel.onLoginSuccess = {
            didSucceed = true
        }

        await viewModel.login()

        XCTAssertTrue(didSucceed)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testLoginWithInvalidCredentialsSetsError() async {
        let viewModel = LoginViewModel()
        viewModel.username = "wronguser"
        viewModel.password = "wrongpass"

        var didSucceed = false
        viewModel.onLoginSuccess = {
            didSucceed = true
        }

        await viewModel.login()

        XCTAssertFalse(didSucceed)
        XCTAssertNotNil(viewModel.errorMessage)
    }

    // MARK: - Customer Retrieval Tests

    func testLoadCustomerSuccess() async {
        let mockService = MockAPIService(shouldFail: false)
        let viewModel = HomeViewModel(apiService: mockService)

        await viewModel.loadCustomer()

        XCTAssertEqual(viewModel.state, .loaded(Customer.mock))
        XCTAssertEqual(viewModel.customer, Customer.mock)
    }

    func testLoadCustomerFailureSetsFailedState() async {
        let mockService = MockAPIService(shouldFail: true, error: .serverError)
        let viewModel = HomeViewModel(apiService: mockService)

        await viewModel.loadCustomer()

        if case .failed(let message) = viewModel.state {
            XCTAssertFalse(message.isEmpty)
        } else {
            XCTFail("Expected .failed state, got \(viewModel.state)")
        }
        XCTAssertNil(viewModel.customer)
    }
}
