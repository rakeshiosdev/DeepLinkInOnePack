//
//  AppNavigator.swift
//  DeepLinkPractice
//
//  Created by Rakesh's MacBook on 15/02/26.
//

import Combine
import SwiftUI

protocol Navigator: ObservableObject {
    func navigate(to route: AppRoute)
    func goBack()
    func popToRoot()
    func replace(with route: AppRoute)
    func setStack(_ routes: [AppRoute])
    func handleDeepLink(_ url: URL)
}

final class AppNavigator: Navigator {
    @Published var path = NavigationPath()
    
    func navigate(to route: AppRoute) {
        path.append(route)
    }
    
    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
    
    func replace(with route: AppRoute) {
        path = NavigationPath()
        path.append(route)
    }
    
    func setStack(_ routes: [AppRoute]) {
        path = NavigationPath()
        routes.forEach { path.append($0) }
    }
    
    func handleDeepLink(_ url: URL) {
        //  "myapp://profile/user/"
        guard url.scheme == "myapp" else { return }

        let host = url.host ?? ""
        let components = url.pathComponents.filter { $0 != "/" }
        
        switch host {
        case "profile":
            if components.contains("user") {
                setStack([.profile, .userDetail])
            } else {
                navigate(to: .profile)
            }
            
        case "setting":
            navigate(to: .setting)
            
        default:
            break
        }
    }
}
