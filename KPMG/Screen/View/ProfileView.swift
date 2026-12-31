//
//  ProfileView.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import SwiftUI

struct ProfileView: View {
    @Environment(Router.self) private var router
    var customer: Customer? = nil

    var body: some View {
        List {

            if let customer {
                Section(AppStrings.Profile.customerDetails) {

                    LabeledContent(AppStrings.Profile.name, value: customer.name)

                    LabeledContent(AppStrings.Profile.username, value: "@\(customer.username)")

                    LabeledContent(AppStrings.Profile.email, value: customer.email)

                    if let phone = customer.phone {
                        LabeledContent(AppStrings.Profile.phone, value: phone)
                    }
                }
            } else {
                Section(AppStrings.Profile.customerDetails) {
                    Text(AppStrings.Profile.notLoaded)
                        .foregroundStyle(.secondary)
                }
            }

            Section {
                Button(role: .destructive) {
                    router.setRoot(.login)
                } label: {
                    Text(AppStrings.Profile.logout)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
        }
        .navigationTitle(AppStrings.Profile.title)
    }
}
