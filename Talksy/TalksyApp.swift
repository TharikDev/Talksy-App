//
//  TalksyApp.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import SwiftUI

@main
struct TalksyApp: App {
    let persistenceController = PersistenceController.shared
    
    @StateObject private var appState = AppState()
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
                .preferredColorScheme(.dark)
        }
    }
}
