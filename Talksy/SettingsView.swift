//
//  SettingsView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var auth = AuthManager.shared
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    
                    // MARK: - Profile Section
                    if let user = auth.currentUser {
                        HStack(spacing: 16) {
                            Image(systemName: "person.fill")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(AppColors.accent, lineWidth: 2))
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(user.username)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text(user.email)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 16).fill(AppColors.background))
                        .padding(.horizontal)
                    }
                    
                    // MARK: - Change Password
                    settingsRow(icon: "key.fill", title: "Change Password")
                    
                    // MARK: - Notification Preferences
                    sectionHeader("Notification Preferences")
                    settingsRow(icon: "heart.fill", title: "'Lives' Reminders")
                    settingsRow(icon: "bell.fill", title: "General Chat Notifications")
                    
                    // MARK: - Privacy & Security
                    sectionHeader("Privacy & Security")
                    settingsRow(icon: "lock.shield.fill", title: "Data Privacy")
                    settingsRow(icon: "nosign", title: "Blocked Users")
                    
                    // MARK: - General App Settings
                    sectionHeader("General App Settings")
                    settingsRow(icon: "paintpalette.fill", title: "Theme")
                    settingsRow(icon: "globe", title: "Language")
                    settingsRow(icon: "questionmark.circle.fill", title: "Help & Support")
                    settingsRow(icon: "info.circle.fill", title: "About")
                    
                    // MARK: - Log Out
                    Button(action: {
                        auth.signOut()
                        appState.isLoggedIn = false
                    }) {
                        Text("Log Out")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(RoundedRectangle(cornerRadius: 16).fill(Color.red))
                            .padding(.horizontal)
                    }
                    .padding(.top, 10)
                    
                    Spacer(minLength: 30)
                }
                .padding(.top)
            }
            .navigationTitle("Settings")
            .background(AppColors.background.ignoresSafeArea())
        }
    }
    
    // MARK: - Reusable Row
    private func settingsRow(icon: String, title: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(AppColors.accent)
                .frame(width: 28)
            Text(title)
                .foregroundColor(.white)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 16).fill(AppColors.background))
        .padding(.horizontal)
    }
    
    private func sectionHeader(_ text: String) -> some View {
        HStack {
            Text(text)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(AppColors.muted)
                .padding(.horizontal)
            Spacer()
        }
    }
}
