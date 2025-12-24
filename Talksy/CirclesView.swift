//
//  CirclesView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//
import Foundation
import SwiftUI

struct CirclesView: View {
    @EnvironmentObject var appState: AppState
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                HStack { Text("Circles").font(.title2).bold().foregroundColor(.white); Spacer(); Button(action: {}) { Image(systemName: "plus.circle.fill").foregroundColor(AppColors.accent) } }
                    .padding()
                
                List(appState.contacts) { c in
                    HStack(spacing: 12) {
                        Image(systemName: "person.fill") // <- remove systemName
                              .resizable()
                              .frame(width: 48, height: 48)
                              .clipShape(Circle())
                              .overlay(Circle().stroke(AppColors.accent, lineWidth: 2))
                        VStack(alignment: .leading) {
                            Text(c.name).foregroundColor(.white);
                            Text(c.subtitle).font(.caption).foregroundColor(AppColors.muted)
                        }
                        Spacer()
                    }
                    .listRowBackground(AppColors.background)
                }
                .listStyle(.plain)
            }
            .background(AppColors.background.ignoresSafeArea())
        }
    }
}
