//
//  NotificationManager.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import Foundation
import UserNotifications

final class NotificationManager {
    static let shared = NotificationManager()
    private init() {}
    
    func requestAuthorization() async -> Bool {
        await withCheckedContinuation { cont in
            UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
                cont.resume(returning: granted)
            }
        }
    }
    
    func scheduleLowLivesReminder(in seconds: TimeInterval = 10) {
        let content = UNMutableNotificationContent()
        content.title = "Lives running low"
        content.body = "You have only a few lives left — check your circles."
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: seconds, repeats: false)
        let req = UNNotificationRequest(identifier: "low_lives_\(UUID())", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(req)
    }
}
