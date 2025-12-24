//
//  Models.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//
import Foundation
import SwiftUI
import UIKit

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        switch hex.count {
        case 6: (r, g, b) = (int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default: (r, g, b) = (0, 0, 0)
        }
        self.init(.sRGB, red: Double(r)/255, green: Double(g)/255, blue: Double(b)/255)
    }
}

struct AppColors {
    static let background = Color(hex: "0D0D0D")
    static let card = Color(hex: "1A0E12")
    static let accent = Color(hex: "FF2D7A")
    static let muted = Color(hex: "9E8F95")
}

struct Contact: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var name: String
    var subtitle: String
    var phone: String
    var avatarName: String
    var isSelected: Bool = false
}

struct Message: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var contactID: UUID
    var text: String
    var isMe: Bool
    var time: Date = Date()
}

struct User: Codable, Identifiable {
    var id: UUID = UUID()
    var username: String
    var email: String
    var avatarName: String
}


struct SampleData {
    static let defaultContacts: [Contact] = [
        Contact(name: "Sophia", subtitle: "3 lives", phone: "555-1111", avatarName: "avatar_1"),
        Contact(name: "Ethan", subtitle: "1 life", phone: "555-2222", avatarName: "avatar_2"),
        Contact(name: "Olivia", subtitle: "2 lives", phone: "555-3333", avatarName: "avatar_3")
    ]
    
    static func defaultMessages(for contacts: [Contact]) -> [Message] {
        var arr: [Message] = []
        for c in contacts {
            arr.append(Message(contactID: c.id, text: "Hey! How's it going?", isMe: false))
            arr.append(Message(contactID: c.id, text: "All good here!", isMe: true))
        }
        return arr
    }
}




struct DefaultAvatarView: View {
    var size: CGFloat = 44
    var body: some View {
        ZStack {
            Circle()
                .fill(AppColors.accent.opacity(0.2)) // light pink circle background
                .frame(width: size, height: size)
            
            Image(systemName: "person.fill")
                .resizable()
                .scaledToFit()
                .frame(width: size * 0.55, height: size * 0.55)
                .foregroundColor(AppColors.accent) // pink icon
        }
    }
}
