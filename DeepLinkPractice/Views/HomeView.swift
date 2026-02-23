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
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Home View")
            
            Button("Prefers In App") {
                openURL(URL(string: "https://www.google.com/")!, prefersInApp: true)
            }
            
            Button("Go Setting") {
                router.navigate(to: .setting)
            }
            
            Button("Direct call") {
                let url = URL(string: "myapp://profile/user/")!
                router.handleDeepLink(url)
            }
            
            Button("Trigger onOpenURL") {
                let url = URL(string: "myapp://profile/user/")!
                openURL(url)
            }
            
            Button("Schedule Notification in 5 seconds") {
                scheduleNotification(title: "Hello", body: "This is local notification", timeInterval: 2)
            }
        }
        .padding()
        .navigationTitle("Home")
    }
    
    func scheduleNotification(
        title: String,
        body: String,
        timeInterval: TimeInterval
    ) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        
        content.userInfo = [
            "deepLink": "myapp://profile/user/"
        ]
        
        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: timeInterval,
            repeats: false
        )
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current().add(request)
    }
}

#Preview {
    HomeView()
}
