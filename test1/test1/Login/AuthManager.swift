//
//  AuthManager.swift
//  test1
//
//  Created by Lucie Pacáková on 17.10.2023.
//

import Foundation
import RealmSwift

class AuthManager: ObservableObject {
    // published property
    @Published var email: String = ""
    @Published var password: String = ""
    
    // chyba nemusi nastat -> proto ?
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    
    // anonymni prihlaseni
    func anonymousLogin() {
        isLoading = true
        errorMessage = nil
        
        app.login(credentials: .anonymous) { [weak self] result in
            
            // na hlavnim vlakne zavolej asynchronne, predavame result do mainu
            // result je ve dvou vlaknech -- je sdilenym zdrojem -> weak self --> nebran zaniknuti vlakna
            DispatchQueue.main.async {
                switch(result) {
                case .success(let user):
                    print("Logged in as anonymous user... with ID: \(user.id)")
                case .failure(let error):
                    // optional kvuli tomu, ze vlakno s result uz nemusi existovat
                    self?.errorMessage = "Cannot log in, because...\(error.localizedDescription)"
                }
                
                self?.isLoading = false
            }
        }
    }
}
