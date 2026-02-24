//
//  HomeViewModel.swift
//  DeepLinkPractice
//
//  Created by Rakesh's MacBook on 24/02/26.
//

import Foundation
import UserNotifications

final class HomeViewModel {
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
