//
//  ChatListView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import Foundation
import SwiftUI

struct ChatListView: View {
    
    @EnvironmentObject var appState: AppState
    @State private var query = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack { Text("Chat").font(.title2).bold().foregroundColor(.white); Spacer();
                    Button(action: { NotificationManager.shared.scheduleLowLivesReminder(in: 5) }) { Image(systemName: "bell.fill").foregroundColor(AppColors.accent) } }
                    .padding()
                TextField("Search", text: $query).textFieldStyle(.roundedBorder).padding(.horizontal)
                
                List {
                    ForEach(filteredContacts(), id: \.id) { contact in
                        NavigationLink(value: contact) {
                            HStack {
                                Image(systemName: "person.fill")
                                    .resizable()
                                    .frame(width: 44, height: 44)
                                    .clipShape(Circle())
                                    .overlay(Circle().stroke(AppColors.accent, lineWidth: 2))
                                VStack(alignment: .leading) {
                                    Text(contact.name).foregroundColor(.white);
                                    Text(lastPreview(for: contact)).font(.caption).foregroundColor(AppColors.muted)
                                }
                                Spacer()
                                Text("2d").font(.caption).foregroundColor(AppColors.muted)
                            }
                            .padding(.vertical, 8)
                            .listRowBackground(AppColors.background)
                        }
                    }
                }
                .listStyle(.plain)
                .navigationDestination(for: Contact.self) { contact in
                    ChatView(contact: contact)
                }
            }
            .background(AppColors.background.ignoresSafeArea())
        }
    }
    
    func filteredContacts() -> [Contact] {
        guard !query.isEmpty else { return appState.contacts }
        return appState.contacts.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }
    
    func lastPreview(for contact: Contact) -> String {
        appState.messages.reversed().first(where: { $0.contactID == contact.id })?.text ?? "No messages"
    }
}
