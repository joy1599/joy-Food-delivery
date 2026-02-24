////
////  SettingsView.swift
////  Food Delivery Project
////
////  Created by Joy Prasanna on 12/02/26.
////
//
////
////  SettingsView.swift
////  EasyBuy
////
////  Created by Kiruthiga on 27/12/24.
////
//
import Foundation

import SwiftUI

struct SettingsView: View {
    var presenter : SettingsPresenter
    @State private var username: String = "ABC"
    @State private var email: String = "abc@gmail.com"
    
    @State private var tempUsername: String = ""
    @State private var tempEmail: String = ""
    
    @State private var isEditing = false
    
    var body: some View {
        List {
            Section {
                
                if isEditing {
                    TextField("Username", text: $tempUsername)
                    TextField("Email", text: $tempEmail)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                } else {
                    HStack {
                        Text("Username")
                        Spacer()
                        Text(username)
                            .foregroundColor(.gray)
                    }
                    
                    HStack {
                        Text("Email")
                        Spacer()
                        Text(email)
                            .foregroundColor(.gray)
                    }
                }
                
            } header: {
                HStack {
                    Text("Profile Info")
                        .font(.headline)
                    
                    Spacer()
                    
                    if isEditing {
                        HStack(spacing: 12) {
                            Button("Cancel") {
                                isEditing = false
                            }
                            
                            Button("Save") {
                                username = tempUsername
                                email = tempEmail
                                isEditing = false
                            }
                            .bold()
                        }
                        .foregroundColor(.orange)
                    } else {
                        Button("Edit") {
                            tempUsername = username
                            tempEmail = email
                            isEditing = true
                        }
                        .foregroundColor(.orange)
                    }
                }
            }
            
            Section(header: Text("Security")) {
                NavigationLink {
                    ChangePasswordView()
                } label: {
                    HStack {
                        Image(systemName: "key.fill")
                            .foregroundColor(.orange)
                            .frame(width: 28, height: 28)
                            .background(Color.orange.opacity(0.2))
                            .cornerRadius(6)
                        
                        Text("Change Password")
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Account Settings")
                    .font(.title)       // set your font
                    .foregroundColor(.primary)
                    .fontWeight(.bold)
                    .padding(.top,40)
            }
            
        }
    }
    
    
    // MARK: - Change Password Screen
    struct ChangePasswordView: View {
        @State private var currentPassword: String = ""
        @State private var newPassword: String = ""
        @State private var confirmPassword: String = ""
        
        var body: some View {
            Form {
                Section(header: Text("Current Password")) {
                    SecureField("Enter current password", text: $currentPassword)
                }
                
                Section(header: Text("New Password")) {
                    SecureField("Enter new password", text: $newPassword)
                    SecureField("Confirm new password", text: $confirmPassword)
                }
                
                Section {
                    Button("Update Password") {
                        // TODO: Implement password change logic
                        print("Password updated")
                    }
                    .foregroundColor(.orange)
                    .frame(maxWidth: .infinity, alignment: .center)
                }
            }
            .navigationTitle("Change Password")
        }
    }
    
}
