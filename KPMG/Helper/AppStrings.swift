//
//  AppStrings.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation
import Foundation

struct AppStrings {

    // MARK: - Auth
    struct Auth {
        static let kWelcome = "Welcome Back"
        static let kSignIn = "Sign In"
        static let kLogin = "Login"

        static let kSignInDescription = "Sign in to access your accounts"

        static let kUsername = "Username"
        static let kPassword = "Password"

        static let kDemoCredentials = "Demo credentials: testuser / Password123"

        static let kUsernameAccessibility = "Username"
        static let kPasswordAccessibility = "Password"
        static let kLoginHint = "Signs in with the entered credentials"
        static let kErrorPrefix = "Error: %@"
    }
    
    struct Home {
        static let kTitle = "Account Summary"
        static let customerNotFound = "There is no customer found!"
        static let loadingCustomer = "Loading customer profile..."
        static let notLoading = "Unable to load customer"
        static let retry = "Retry"
        static let customer = "Customer"
        static let yourAccount = "Your Accounts"
        static func welcome(_ name: String) -> String {
            return "Welcome, \(name)"
        }
    }
    
    struct AccountDetails {
        static let accountOverView = "Account Overview"
        static let accountType = "Account Type"
        static let accountNumber = "Account Number"
        static let availableBalance = "Available Balance"
        static let status = "Status"
        static let active = "Active"
        static let currency = "Currency"
       
        static func currencySymbol(_ symbol: String) -> String {
            return "GBP, \(symbol)"
        }
    }
    
    struct Payment {
        static let title = "Payments"
        static let dataNotFound = "Transfers, bill payments, and standing orders will appear here."
    }
    
    struct Cards {
        static let title = "Cards"
        static let dataNotFound = "Manage your debit and credit cards, freeze cards, and view PINs here."
    }
    
   
    struct Profile {
        static let title = "Profile"
        static let customerDetails = "Customer Details"
        static let name = "Name"
        static let username = "Username"
        static let email = "Email"
        static let phone = "Phone"
        static let notLoaded = "Customer information is not loaded yet."
        static let logout = "Log Out"

    }
}
