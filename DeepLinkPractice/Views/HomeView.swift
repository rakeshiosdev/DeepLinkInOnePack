//
//  ContentView.swift
//  DeepLinkPractice
//
//  Created by Rakesh's MacBook on 15/02/26.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var router: AppNavigator
    @Environment(\.openURL) private var openURL
     private let viewModel = HomeViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            
            DSButton {
                openURL(URL(string: "https://www.google.com/")!, prefersInApp: true)
            } label: {
                Text("Open Google (In-App Browser)")
                    .font(.system(size: 16, weight: .semibold, design: .monospaced))
            }
            
            DSButton {
                router.navigate(to: .setting)
            } label: {
                Text("Go to Settings Screen")
                    .font(.system(size: 16, weight: .semibold, design: .monospaced))
            }
            
            DSButton {
                let url = URL(string: "myapp://profile/user/")!
                router.handleDeepLink(url)
            } label: {
                Text("Open Profile via Router (Deep Link)")
                    .font(.system(size: 16, weight: .semibold, design: .monospaced))
            }
            
            DSButton {
                let url = URL(string: "myapp://profile/user/")!
                openURL(url)
            } label: {
                Text("Open Profile via onOpenURL")
                    .font(.system(size: 16, weight: .semibold, design: .monospaced))
            }
            
            DSButton {
                viewModel.scheduleNotification(title: "Hello", body: "This is local notification", timeInterval: 2)
            } label: {
                Text("Schedule Local Notification (2 sec)")
                    .font(.system(size: 16, weight: .semibold, design: .monospaced))
            }
            
        }
        .padding()
        .navigationTitle("Home")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    HomeView()
}
