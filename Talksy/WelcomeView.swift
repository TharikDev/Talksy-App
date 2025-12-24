//
//  WelcomeView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import Foundation
import SwiftUI


struct WelcomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.background.ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Spacer()
                    
                    Image(systemName: "heart.fill")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .foregroundColor(AppColors.accent)
                    
                    Text("Connect with Care")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)
                    
                    Text("Each conversation costs a 'Life'. Choose wisely, chat deeply.")
                        .foregroundColor(AppColors.muted)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                    
                    Spacer()
                    
                    VStack(spacing: 12) {
                        NavigationLink(destination: SignupView()) {
                            Text("Sign Up")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(AppColors.accent)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        .buttonStyle(ScaleButtonStyle())
                        
                        NavigationLink(destination: LoginView()) {
                            Text("Log In")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(AppColors.card)
                                .foregroundColor(AppColors.accent)
                                .cornerRadius(12)
                        }
                        .buttonStyle(ScaleButtonStyle())
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 40)
                }
            }
        }
    }
}

struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .opacity(configuration.isPressed ? 0.95 : 1)
    }
}
