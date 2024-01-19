//
//  MyContentView.swift
//  pok2
//
//  Created by Lucie Pacáková on 18.01.2024.
//

import SwiftUI
import RealmSwift

struct MyContentView: View {
    @ObservedObject var app: RealmSwift.App
    
    var body: some View {
        // prihlaseny uzivatel?
        if let user = self.app.currentUser {
            
            // mame uzivatele
            // jestlize user ma zapnutou flexibleSync
            let config = user.flexibleSyncConfiguration(initialSubscriptions: { subs in
                
                // mas subs na downloading hub?
                if let foundSubscription = subs.first(named: "all-cards") {
                    
                    // subs je nadefinovana
                    // zaktualizuj vsechny entity Card, ke kterym mas pristup
                    foundSubscription.updateQuery(toType: Card.self)
                } else {
                    // subs neni -> pridat
                    subs.append(QuerySubscription<Card>(name: "all-cards"))
                }
            }, rerunOnOpen: true)
            
            // Loading view -- data/progressBar/...
            RealmLoadingView()
                .environment(\.realmConfiguration, config)
            
        } else {
            LoginView()
        }
    }
}
