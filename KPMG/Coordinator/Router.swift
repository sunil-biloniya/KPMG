//
//  Router.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation

@Observable
class Router {
    var path: [AppRoute] = []
    var root: AppRoute = .splash

    func push(to route: AppRoute) {
        path.append(route)
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        var next = path
        next.removeLast()
        path = next
    }
    
    func popToRoot() {
        path.removeAll()
    }
    
    func reset(to route: AppRoute) {
        path = [route]
    }
    
    func setRoot(_ route: AppRoute) {
        root = route
        path.removeAll()
    }
}

enum AppRoute: Hashable {
    case splash
    case login
    case tabbar
    case home
    case payments
    case card
    case profile
    case accountDetails(BankAccount)
}
