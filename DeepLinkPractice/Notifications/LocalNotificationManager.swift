//
//  LocalNotificationManager.swift
//  DeepLinkPractice
//
//  Created by Rakesh's MacBook on 15/02/26.
//

import UserNotifications
import Combine

final class LocalNotificationManager: ObservableObject {
    
    static let shared = LocalNotificationManager()
    
    private init() {}
    
    // Request Permission
    func requestPermission() async -> Bool {
        do {
            return try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .sound, .badge])
        } catch {
            print("Permission error:", error)
            return false
        }
    }
    
    // Schedule Notification
    func scheduleNotification(
        title: String,
        body: String,
        timeInterval: TimeInterval
    ) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        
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
