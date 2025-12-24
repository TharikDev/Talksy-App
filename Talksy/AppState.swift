//
//  AppState.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import SwiftUI

@MainActor
final class AppState: ObservableObject {
    @Published var isLoggedIn: Bool = false {
        didSet { UserDefaults.standard.set(isLoggedIn, forKey: "isLoggedIn") }
    }
    @Published var contacts: [Contact] = [] { didSet { saveContacts() } }
    @Published var messages: [Message] = [] { didSet { saveMessages() } }
    
    private let contactsFile = "contacts.json"
    private let messagesFile = "messages.json"
    
    init() {
        loadAll()
    }
    
    func loadAll() {
        if let loadedContacts: [Contact] = PersistenceManager.shared.load(contactsFile, as: [Contact].self) {
            contacts = loadedContacts
        } else {
            contacts = SampleData.defaultContacts
        }
        
        if let loadedMessages: [Message] = PersistenceManager.shared.load(messagesFile, as: [Message].self) {
            messages = loadedMessages
        } else {
            messages = SampleData.defaultMessages(for: contacts)
        }
        
        // load login state
        isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
    }
    
    func addMessage(_ msg: Message) {
        withAnimation(.spring()) { messages.append(msg) }
        saveMessages()
    }
    
    func saveContacts() { PersistenceManager.shared.save(contacts, to: contactsFile) }
    func saveMessages() { PersistenceManager.shared.save(messages, to: messagesFile) }
}
