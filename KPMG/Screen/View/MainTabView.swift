//
//  MainTabView.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import SwiftUI


struct MainTabView: View {
    @Environment(Router.self) private var router
    @State private var selectedTab = 0
    @State private var homeViewModel: HomeViewModel

    init(apiService: APIServiceProtocol) {
        _homeViewModel = State(initialValue: HomeViewModel(apiService: apiService))
    }

    var body: some View {
        TabView(selection: $selectedTab) {

            HomeView(viewModel: homeViewModel)
                .tabItem {
                    Image(systemName: TabBar.home.systemImage)
                    Text(TabBar.home.rawValue)
                }
                .tag(0)

            PaymentsView()
                .tabItem {
                    Image(systemName: TabBar.payments.systemImage)
                    Text(TabBar.payments.rawValue)
                }
                .tag(1)

            CardView()
                .tabItem {
                    Image(systemName: TabBar.cards.systemImage)
                    Text(TabBar.profile.rawValue)
                }
                .tag(2)
            
            ProfileView(customer: homeViewModel.customer)
                .tabItem {
                    Image(systemName: TabBar.profile.systemImage)
                    Text(TabBar.profile.rawValue)
                }
                .tag(3)
        }
    }
}
