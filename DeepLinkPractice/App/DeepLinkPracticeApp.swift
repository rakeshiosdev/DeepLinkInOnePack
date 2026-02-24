//
//  DeepLinkPracticeApp.swift
//  DeepLinkPractice
//
//  Created by Rakesh's MacBook on 15/02/26.
//

import SwiftUI

@main
struct DeepLinkPracticeApp: App {
    @StateObject private var router = AppNavigator()
    
    init() {
        let center = UNUserNotificationCenter.current()
        center.delegate = NotificationDelegate.shared
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.systemBlue
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]

        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        
        Task {
            await LocalNotificationManager.shared.requestPermission()
        }
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                HomeView()
                    .navigationDestination(for: AppRoute.self) { route in
                        route.destination()
                    }
            }
            .environmentObject(router)
            .onOpenURL { url in
                router.handleDeepLink(url)
            }
            .onAppear {
                NotificationDelegate.shared.deepLinkHandler = { url in
                    router.handleDeepLink(url)
                }
            }
        }
    }
}
