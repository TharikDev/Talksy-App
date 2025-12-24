//
//  ThemedTextField.swift
//  Talksy
//
//  Created by Marberx Technologies on 19/09/25.
//

import SwiftUI

struct ThemedTextField: View {
    var icon: String
    var placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    
    @State private var isHidden: Bool = true
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(AppColors.accent)
            
            if isSecure && isHidden {
                SecureField(placeholder, text: $text)
                    .foregroundColor(.white)
            } else {
                TextField(placeholder, text: $text)
                    .foregroundColor(.white)
            }
            
            if isSecure {
                Button(action: { isHidden.toggle() }) {
                    Image(systemName: isHidden ? "eye.slash.fill" : "eye.fill")
                        .foregroundColor(AppColors.muted)
                }
            }
        }
        .padding()
        .background(AppColors.card)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(AppColors.accent.opacity(0.6), lineWidth: 1)
        )
        .padding(.horizontal)
    }
}
