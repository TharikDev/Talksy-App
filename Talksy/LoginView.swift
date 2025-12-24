//
//  LoginView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import Foundation
import SwiftUI


struct LoginView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    @StateObject private var auth = AuthManager.shared
    
    @State private var email = ""
    @State private var password = ""
    @State private var isSigningIn = false
    @State private var errorMessage: String?
    
    // Focus state for text fields
    enum Field: Hashable { case email, password }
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
                
                Text("Welcome back")
                    .font(.largeTitle).bold()
                    .foregroundColor(.white)
                
                // MARK: - TextFields
                ThemedTextField(icon: "envelope.fill", placeholder: "Email or Username", text: $email)
                    .focused($focusedField, equals: .email)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .password }
                
                ThemedTextField(icon: "lock.fill", placeholder: "Password", text: $password, isSecure: true)
                    .focused($focusedField, equals: .password)
                    .submitLabel(.done)
                    .onSubmit { signIn() }
                
                if let msg = errorMessage {
                    Text(msg)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                
                // MARK: - Login Button
                Button(action: signIn) {
                    if isSigningIn { ProgressView().tint(.white) }
                    else { Text("Log In").bold() }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(AppColors.accent)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.horizontal)
                
                // Don't have an account?
                HStack {
                    Text("Don't have an account?")
                        .foregroundColor(AppColors.muted)
                    NavigationLink(destination: SignupView()) {
                        Text("Sign Up")
                            .foregroundColor(AppColors.accent)
                            .bold()
                    }
                }
                
                Spacer(minLength: 40)
            }
            .padding(.top)
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
        .navigationBarBackButtonHidden()
    }
    
    func signIn() {
        isSigningIn = true
        Task {
            do {
                try await AuthManager.shared.signIn(email: email, password: password)
                appState.isLoggedIn = true
                isSigningIn = false
                dismiss()
            } catch {
                errorMessage = error.localizedDescription
                isSigningIn = false
            }
        }
    }
}





