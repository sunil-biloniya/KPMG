//
//  KPMGApp.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import SwiftUI

@main
struct KPMGApp: App {
    @State private var router = Router()
    private let apiService: APIServiceProtocol = APIService()
    var body: some Scene {
        WindowGroup {
            appNavigation
                .environment(router)
        }
    }
}

extension KPMGApp {
    private var appNavigation: some View {
        NavigationStack(path: $router.path) {
            viewFor(route: router.root)
                .id(router.root)
                .navigationDestination(for: AppRoute.self) { route in
                    viewFor(route: route)
                }
        }
    }
    @ViewBuilder
    func viewFor(route: AppRoute) -> some View {
        switch route {
        case .splash:
            SplashView()
        case .login:
            LoginView()
        case .tabbar:
            MainTabView(apiService: apiService)
        case .home:
            HomeView(viewModel: HomeViewModel(apiService: apiService))
        case .payments:
            PaymentsView()
        case .card:
            CardView()
        case .profile:
            ProfileView()
        case .accountDetails(let account):
            AccountDetailsView(account: account)
        }
    }
}
