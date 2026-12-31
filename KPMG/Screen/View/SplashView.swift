//
//  SplashView.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import SwiftUI

struct SplashView: View {
    @Environment(Router.self) private var router

    var body: some View {
        Image("ic_splash")
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
            .task {
                try? await Task.sleep(for: .seconds(1.5))
                let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
                router.setRoot(isLoggedIn ? .tabbar : .login)
            }
    }
}
