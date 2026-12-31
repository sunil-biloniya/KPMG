//
//  PaymentsView.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import SwiftUI

struct PaymentsView: View {
    var body: some View {
        ContentUnavailableView(
            AppStrings.Payment.title,
            systemImage: "arrow.left.arrow.right.circle",
            description: Text(AppStrings.Payment.dataNotFound)
        )
        .navigationTitle(AppStrings.Payment.title)
    }
}

#Preview {
    PaymentsView()
}
