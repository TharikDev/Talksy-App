//
//  SignUpView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import Foundation
import SwiftUI


struct SignupView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    @StateObject private var auth = AuthManager.shared
    
    @State private var email = ""
    @State private var username = ""
    @State private var password = ""
    @State private var isSigningUp = false
    
    // Focus state for text fields
    enum Field: Hashable { case email, username, password }
    @FocusState private var focusedField: Field?
    
    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()
            
            VStack(spacing: 24) {
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left").foregroundColor(AppColors.accent)
                    }
                    Spacer()
                }
                .padding(.horizontal)
                
                Text("Sign Up")
                    .font(.largeTitle).bold()
                    .foregroundColor(.white)
                
                // MARK: - TextFields
                ThemedTextField(icon: "envelope.fill", placeholder: "Email", text: $email)
                    .focused($focusedField, equals: .email)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .username }
                
                ThemedTextField(icon: "person.fill", placeholder: "Username", text: $username)
                    .focused($focusedField, equals: .username)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .password }
                
                ThemedTextField(icon: "lock.fill", placeholder: "Password", text: $password, isSecure: true)
                    .focused($focusedField, equals: .password)
                    .submitLabel(.done)
                    .onSubmit { signUp() }
                
                // MARK: - Sign Up Button
                Button(action: signUp) {
                    if isSigningUp { ProgressView().tint(.white) }
                    else { Text("Sign Up").bold() }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(AppColors.accent)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.horizontal)
                
                // Already have an account?
                HStack {
                    Text("Already have an account?")
                        .foregroundColor(AppColors.muted)
                    NavigationLink(destination: LoginView()) {
                        Text("Login")
                            .foregroundColor(AppColors.accent)
                            .bold()
                    }
                }
                
                Spacer(minLength: 40)
            }
            .padding(.top)
        }
        .ignoresSafeArea(.keyboard, edges: .bottom) // prevent keyboard push
        .navigationBarBackButtonHidden()
    }
    
    func signUp() {
        isSigningUp = true
        Task {
            do {
                try await AuthManager.shared.signUp(username: username, email: email, password: password)
                appState.isLoggedIn = true
                isSigningUp = false
                dismiss()
            } catch {
                isSigningUp = false
                print("Signup failed: \(error.localizedDescription)")
            }
        }
    }
}





