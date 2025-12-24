//
//  SelectContactsView.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import Foundation
import SwiftUI

struct SelectContactsView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var query = ""
    @State private var contacts = SampleData.defaultContacts
    
    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()
            VStack {
                HStack {
                    Text("Select Contacts")
                        .font(.headline)
                        .bold()
                    Spacer()
                }
                .padding()
                
                TextField("Search contacts", text: $query)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                
                List {
                    ForEach($contacts, id: \.id) { $c in
                        HStack {
                            Image(systemName: c.avatarName ?? "person")
                            VStack(alignment: .leading) {
                                Text(c.name)
                                Text(c.phone)
                                    .font(.caption)
                                    .foregroundColor(AppColors.muted)
                            }
                            Spacer()
                            Button(action: { c.isSelected.toggle() }) {
                                Image(systemName: c.isSelected ? "checkmark.circle.fill" : "circle")
                                    .foregroundColor(c.isSelected ? AppColors.accent : AppColors.muted)
                            }
                        }
                        .listRowBackground(AppColors.background)
                    }
                }
                .listStyle(.plain)
                
                Button(action: { presentationMode.wrappedValue.dismiss() }) {
                    Text("Add \(contacts.filter { $0.isSelected }.count) Contacts")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(AppColors.accent)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding()
                }
            }
        }
    }
}
