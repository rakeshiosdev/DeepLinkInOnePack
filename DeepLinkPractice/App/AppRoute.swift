//
//  AppRoute.swift
//  DeepLinkPractice
//
//  Created by Rakesh's MacBook on 15/02/26.
//

import SwiftUI

enum AppRoute: Hashable {
    case home
    case profile
    case setting
    case userDetail
    
}

extension AppRoute {
    
    @ViewBuilder
    func destination() -> some View {
        switch self {
        case .home:
            HomeView()
            
        case .profile:
            ProfileView()
            
        case .setting:
            SettingView()
            
        case .userDetail:
            UserDetailView()
        }
    }
}
