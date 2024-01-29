//
//  LoadingView.swift
//  pok2
//
//  Created by Lucie Pacáková on 27.12.2023.
//

import SwiftUI

struct LoginView: View {
    @StateObject
    var auth = AuthManager()
    
    var body: some View {
//        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        
        if let errorMessage = auth.errorMessage {
            Text(errorMessage)
//              todo  .foregroundStyle(.red)
        }
        
        if auth.isLoading {
            ProgressView()
        }
        
        Button("Log In Anonymously"){
            auth.anonymousLogin()
        }
        .buttonStyle(.borderless)
        .padding()
    }
}

#Preview {
    LoginView()
}
