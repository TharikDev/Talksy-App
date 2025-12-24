//
//  ContactDetailView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//
import Foundation
import SwiftUI


struct ContactDetailView: View {
    var contact: Contact
    @Environment(\.dismiss) var dismiss
    @State private var timeline = [
        "Life Lost Yesterday",
        "Life Gained 2 days ago",
        "Life Lost 3 days ago"
    ]
    
    var body: some View {
        ZStack { AppColors.background.ignoresSafeArea()
            VStack(spacing: 16) {
                
                // MARK: - Close Button
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                            .padding(8)
                            .background(Circle().fill(AppColors.card.opacity(0.6)))
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 12)
                
                // MARK: - Profile
                Image(systemName: "person.fill") // <- remove systemName
                    .resizable()
                    .frame(width: 120, height: 120)
                    .clipShape(Circle())
                    .padding(.top, 10)
                    .overlay(Circle().stroke(AppColors.accent, lineWidth: 2))
                
                Text(contact.name)
                    .font(.title2)
                    .bold()
                    .foregroundColor(.white)
                
                // MARK: - Timeline
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(timeline, id: \.self) { item in
                        HStack {
                            Image(systemName: "clock")
                            Text(item)
                            .foregroundColor(AppColors.muted)
                            Spacer()
                        }
                        .padding()
                        .background(AppColors.card)
                        .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
                
                Button(action: {}) {
                    Text("Revive")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(AppColors.accent)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
    }
}
