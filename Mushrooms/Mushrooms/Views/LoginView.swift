//
//  LoginView.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 03.10.2023.
//

import SwiftUI

struct LoginView: View {
    @Binding var isPresented: Bool
    @StateObject var authManager = AuthManager()
    
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Email", text: $authManager.email)
                    .textFieldStyle(.roundedBorder)
                    .padding()

                SecureField("Password", text: $authManager.password, onCommit: {
                    authManager.login()
                })
                    .textFieldStyle(.roundedBorder)
                    .padding()
                
                if let errorMessage = authManager.errorMessage {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                }
                
                if authManager.isLoading {
                    ProgressView()
                }
                
                VStack {
                    HStack {
                        Button("Register") {
                            authManager.signIn()
                        }
                        .buttonStyle(.bordered)
                        .disabled(authManager.isLoading)
                        
                        Button("Log In"){
                            authManager.login()
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(authManager.isLoading)
                    }
                    
                    
                    Button("Log In Anonymously"){
                        authManager.anonymousLogin()
                    }
                    .buttonStyle(.borderless)
                    .padding()
                    .disabled(authManager.isLoading)
                }
                .padding()
                .navigationTitle("Log In")
                .toolbar{
                    ToolbarItem(placement: .topBarTrailing){
                        Button("Close"){
                            isPresented = false
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    LoginView(isPresented: .constant(true))
}
