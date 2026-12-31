//
//  CardView.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import SwiftUI

struct CardView: View {
    var body: some View {
        ContentUnavailableView(
            AppStrings.Cards.title,
            systemImage: "creditcard",
            description: Text(AppStrings.Cards.dataNotFound)
        )
        .navigationTitle(AppStrings.Cards.title)
    }
}

#Preview {
    CardView()
}
