//
//  AccountDetailsView.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import SwiftUI

struct AccountDetailsView: View {
    let account: BankAccount

    var body: some View {
        List {
            Section(AppStrings.AccountDetails.accountOverView) {
                LabeledContent(AppStrings.AccountDetails.accountType, value: account.type.rawValue)
                LabeledContent(AppStrings.AccountDetails.accountNumber, value: account.maskedNumber)
                LabeledContent(AppStrings.AccountDetails.availableBalance, value: account.formattedBalance)
            }

            Section(AppStrings.AccountDetails.status) {
                LabeledContent(AppStrings.AccountDetails.status, value: AppStrings.AccountDetails.active)
                LabeledContent(AppStrings.AccountDetails.currency, value:AppStrings.AccountDetails.currencySymbol(account.currencySymbol))
            }
        }
        .navigationTitle(account.type.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }
}
