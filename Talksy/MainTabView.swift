//
//  MainTabView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import Foundation
import SwiftUI


struct MainTabView: View {
    var body: some View {
        TabView {
            CirclesView().tabItem { Image(systemName: "person.3.fill"); Text("Circles") }
            ChatListView().tabItem { Image(systemName: "bubble.left.and.bubble.right.fill"); Text("Chat") }
            SettingsView().tabItem { Image(systemName: "gearshape.fill"); Text("Settings") }
        }
        .accentColor(AppColors.accent)
        .background(AppColors.background)
    }
}

