//
//  NotificationDelegate.swift
//  DeepLinkPractice
//
//  Created by Rakesh's MacBook on 15/02/26.
//

import UserNotifications

class NotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
    
    static let shared = NotificationDelegate()
    var deepLinkHandler: ((URL) -> Void)?
    
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification
    ) async -> UNNotificationPresentationOptions {
        return [.banner, .sound]
    }
    
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse
    ) async {
        
        let userInfo = response.notification.request.content.userInfo
        
        if let link = userInfo["deepLink"] as? String,
           let url = URL(string: link) {
            deepLinkHandler?(url)
        }
    }
}


