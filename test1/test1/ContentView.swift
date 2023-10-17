//
//  ContentView.swift
//  test1
//
//  Created by Lucie Pacáková on 17.10.2023.
//

import SwiftUI
import RealmSwift

//struct ContentView: View {
//    var body: some View {
//        VStack {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            Text("Hello, world!")
//        }
//        .padding()
//    }
//}

//---------------

struct ContentView: View {
    @ObservedObject var app: RealmSwift.App
    
    var body: some View {
        // prihlaseny uzivatel?
        if let user = self.app.currentUser {
            
            // mame uzivatele
            // jestlize user ma zapnutou flexibleSync
            let config = user.flexibleSyncConfiguration(initialSubscriptions: { subs in
                
                // mas subs na downloading hub?
                if let foundSubscription = subs.first(named: "all-places") {
                    
                    // subs je nadefinovana
                    // zaktualizuj vsechny entity Measurement, ke kterym mas pristup
                    foundSubscription.updateQuery(toType: Measurement.self)
                } else {
                    
                    // subs neni -> pridat
                    subs.append(QuerySubscription<Measurement>(name: "all-places"))
                }
            }, rerunOnOpen: true)
            
            // Loading view -- data/progressBar/...
            RealmLoadingView()
                .environment(\.realmConfiguration, config)
            
        } else {
            LoginView()
        }
        
        
        //         ---------------
        //        if !mushrooms.isEmpty {
        //            MushroomListView()
        //        } else {
        //            // placeholder nebo preview
        //            ProgressView()
        //                .onAppear(){
        //                    $mushrooms.append(Mushroom())
        //                }
        //        }
        //    }
        //         -----------------
    }
}

//#Preview {
//    ContentView()
//}
