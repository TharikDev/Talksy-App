//
//  AuthManager.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import Foundation

struct StoredCredentials: Codable {
    let email: String
    let password: String
    let username: String
}

final class AuthManager: ObservableObject {
    static let shared = AuthManager()
    
    @Published var currentUser: User? { didSet { saveCurrentUser() } }
    
    private let userFile = "currentUser.json"
    private let credentialsFile = "storedCredentials.json"
    
    private init() {
        loadCurrentUser()
    }
    
    // MARK: - Sign Up
    func signUp(username: String, email: String, password: String) async throws {
        try await Task.sleep(nanoseconds: 700_000_000)
        
        // save credentials securely (for now JSON, in production use Keychain)
        let creds = StoredCredentials(email: email, password: password, username: username)
        PersistenceManager.shared.save(creds, to: credentialsFile)
        
        // create user session
        self.currentUser = User(username: username, email: email, avatarName: "avatar_placeholder")
    }
    
    // MARK: - Sign In
    func signIn(email: String, password: String) async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
        
        guard let savedCreds: StoredCredentials = PersistenceManager.shared.load(credentialsFile, as: StoredCredentials.self)
        else {
            throw NSError(domain: "Auth", code: 404, userInfo: [NSLocalizedDescriptionKey: "No account found. Please sign up first."])
        }
        
        guard savedCreds.email == email && savedCreds.password == password else {
            throw NSError(domain: "Auth", code: 401, userInfo: [NSLocalizedDescriptionKey: "Invalid email or password."])
        }
        
        // login successful
        self.currentUser = User(username: savedCreds.username, email: savedCreds.email, avatarName: "avatar_placeholder")
    }
    
    // MARK: - Sign Out
    func signOut() {
        currentUser = nil
        try? FileManager.default.removeItem(at: PersistenceManager.shared.docsURL().appendingPathComponent(userFile))
    }
    
    // MARK: - Persistence
    private func saveCurrentUser() {
        if let user = currentUser {
            PersistenceManager.shared.save(user, to: userFile)
        }
    }
    
    private func loadCurrentUser() {
        if let loaded: User = PersistenceManager.shared.load(userFile, as: User.self) {
            currentUser = loaded
        }
    }
}

