//
//  AuthManager.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 03.10.2023.
//

import Foundation
import RealmSwift

// chova se stejne jako state property -- ten, kdo to observuje, dostane info o zmene
class AuthManager: ObservableObject {
    // published property
    @Published var email: String = ""
    @Published var password: String = ""
    
    // chyba nemusi nastat -> proto ?
    @Published var errorMessage: String?
    // loading -- zrovna probiha komunikace, zablokovani tlacitka prihlasit?
    @Published var isLoading: Bool = false
    
    // anonymni prihlaseni
    func anonymousLogin() {
        initial()
        var syncUser: User?
        app.login(credentials: .anonymous) { [weak self] result in
            
            // na hlavnim vlakne zavolej asynchronne, predavame result do mainu
            // result je ve dvou vlaknech -- je sdilenym zdrojem -> weak self --> nebran zaniknuti vlakna
            DispatchQueue.main.async {
                switch(result) {
                case .success(let user):
                    syncUser = user
                    print("Logged in as anonymous user... with ID: \(user.id)")
                case .failure(let error):
                    // optional kvuli tomu, ze vlakno s result uz nemusi existovat
                    self?.errorMessage = "Cannot log in, because...\(error.localizedDescription)"
                }
                
                self?.isLoading = false
            }
        }
    }
    
//     prihlaseni bezneho uzivatele
    func login() {
        initial()
        
//        jen extrahovano do prommene
//        let cred = Credentials.emailPassword(email: email, password: password)
        
        app.login(credentials: .emailPassword(email: email, password: password)) { [weak self] result in
            
//             na hlavnim vlakne zavolej asynchronne, predavame result do mainu
//             result je ve dvou vlaknech -- je sdilenym zdrojem -> weak self --> nebran zaniknuti vlakna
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
    
    // odhlaseni
    func logout() {
        initial()
        
        app.currentUser?.logOut() { error in
            // presmerovani na hlavni vlakno
            DispatchQueue.main.async {
                if let error = error {
                    self.errorMessage = "Cannot log out, because...\(error.localizedDescription)"
                }
            }
            
            self.isLoading = false
        }
    }
    
    // registrace noveho uzivatele
    func signIn() {
        initial()
        
        let client = app.emailPasswordAuth
        
        client.registerUser(email: email, password: password, completion: { error in
            if let error = error {
                self.errorMessage = "Cannot register because...\(error.localizedDescription)"
            }
            self.isLoading = false
        })
    }
    
    private func initial() {
        isLoading = true
        errorMessage = nil
    }
    
}
