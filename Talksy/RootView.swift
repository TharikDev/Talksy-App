//
//  RootView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//
import Foundation
import SwiftUI



struct RootView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var auth = AuthManager.shared
    @State private var requestingNotif = false
    
    var body: some View {
        Group {
            if auth.currentUser != nil || appState.isLoggedIn {
                MainTabView()
                    .environmentObject(appState)
            } else {
                WelcomeView()
            }
        }
        .onAppear {
            // request notifications permission once (non-blocking)
            Task {
                let granted = await NotificationManager.shared.requestAuthorization()
                print("Notification granted: \(granted)")
            }
        }
    }
}

