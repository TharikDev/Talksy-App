//
//  ChatView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import SwiftUI

struct ChatView: View {
    var contact: Contact
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var input = ""
    @State private var showContactDetail = false
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: - Custom Header with Hearts
            HStack(spacing: 12) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Circle().fill(AppColors.card.opacity(0.6)))
                }
                
                Spacer()
                
                VStack(spacing: 4) {
                    Button(action: { withAnimation(.spring()) { showContactDetail.toggle() } }) {
                        Text(contact.name)
                            .foregroundColor(.white)
                            .bold()
                    }
                    
                    // Lives Row
                    HStack(spacing: 4) {
                        Image(systemName: "heart.fill").foregroundColor(.pink)
                        Image(systemName: "heart.fill").foregroundColor(.pink)
                        Image(systemName: "heart").foregroundColor(.gray)
                        
//                        Text("2/3 Lives")
//                            .font(.caption)
//                            .foregroundColor(.white.opacity(0.8))
                    }
                }
                
                Spacer()
                
                Image(systemName: "phone.fill")
                    .foregroundColor(.white)
            }
            .padding(.vertical, 10)
            .padding(.horizontal)
            .background(AppColors.background)
            
            // MARK: - Messages List
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(appState.messages.filter { $0.contactID == contact.id }) { msg in
                            messageView(msg)
                                .id(msg.id)
                                .transition(.asymmetric(
                                    insertion: .move(edge: .bottom).combined(with: .opacity),
                                    removal: .opacity
                                ))
                        }
                    }
                    .padding()
                }
                .onChange(of: appState.messages.count) { _ in
                    if let last = appState.messages.last {
                        withAnimation(.easeOut) {
                            proxy.scrollTo(last.id, anchor: .bottom)
                        }
                    }
                }
            }
            
            // MARK: - Input Bar
            HStack {
                TextField("Message", text: $input)
                    .textFieldStyle(.roundedBorder)
                
                Button(action: send) {
                    Image(systemName: "paperplane.fill")
                        .foregroundColor(AppColors.accent)
                }
            }
            .padding()
            .background(AppColors.card)
        }
        .navigationBarBackButtonHidden()
        .background(AppColors.background.ignoresSafeArea())
        .sheet(isPresented: $showContactDetail) {
            ContactDetailView(contact: contact)
                .transition(.scale.combined(with: .opacity))
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
        // Hides tab bar when entering ChatView
        .toolbar(.hidden, for: .tabBar)
    }
    
    @ViewBuilder
    func messageView(_ msg: Message) -> some View {
        HStack {
            if msg.isMe { Spacer() }
            Text(msg.text)
                .padding(12)
                .background(msg.isMe ? AppColors.accent : AppColors.card)
                .foregroundColor(.white)
                .cornerRadius(16)
                .frame(maxWidth: 300, alignment: msg.isMe ? .trailing : .leading)
                .shadow(color: .black.opacity(0.4), radius: 2, x: 0, y: 1)
            if !msg.isMe { Spacer() }
        }
        .animation(.spring(), value: appState.messages)
    }
    
    func send() {
        let text = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        let msg = Message(contactID: contact.id, text: text, isMe: true)
        appState.addMessage(msg)
        input = ""
        
        // Simulate reply after delay
        Task {
            try? await Task.sleep(nanoseconds: 900_000_000)
            let reply = Message(contactID: contact.id, text: "Auto-reply: thanks!", isMe: false)
            appState.addMessage(reply)
        }
    }
}


