//
//  ContentView.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 26.09.2023.
//

import SwiftUI
import RealmSwift

struct ContentView: View {
    //     cv2 commented @ObservedResults(Mushroom.self) // chceme vytahnout entitu Mushroom
    //    var mushrooms
    
    @ObservedObject var app: RealmSwift.App
    
    var body: some View {
        // prihlaseny uzivatel?
        if let user = self.app.currentUser {
            
            // mame uzivatele
            // jestlize user ma zapnutou flexibleSync
            let config = user.flexibleSyncConfiguration(initialSubscriptions: { subs in
                
                // mas subs na downloading hub?
                if let foundSubscription = subs.first(named: "all-mushrooms") {
                    
                    // subs je nadefinovana
                    // zaktualizuj vsechny entity Mushroom, ke kterym mas pristup
                    foundSubscription.updateQuery(toType: Mushroom.self)
                } else {
                    
                    // subs neni -> pridat
                    subs.append(QuerySubscription<Mushroom>(name: "all-mushrooms"))
                }
            }, rerunOnOpen: true)
            
            // Loading view -- data/progressBar/...
            RealmLoadingView()
                .environment(\.realmConfiguration, config)
            
        } else {
            LoginView(isPresented: .constant(true))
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
//    // inicalizace mistniho realmu
//    // k vytvoreni entity s konfiguraci
//    var previewConf = Realm.Configuration.defaultConfiguration
//    
//    // upraveni konf -- vytvoreni DB pouze in memory, zadan jeji nazev
//    previewConf.inMemoryIdentifier = "Preview"
//    
//    // vytvoreni db
//    let realm = try! Realm(configuration: previewConf)
//    
//    //vraceni objektu typu Mushroom
//    let mushrooms = realm.objects(Mushroom.self)
//    
//    if mushrooms.isEmpty {
//        // kdyz ma delat zmeny v objektech, musi byt v modu write
//        do {
//            try realm.write{
//                realm.add(Mushroom())
//                //            realm.add(Mushroom())
//                //            realm.add(Mushroom())
//            }
//        } catch {
//            // todo catch
//        }
//    }
//    return ContentView()
//        .environment(\.realm, realm) // do globalni promenne realm uloz realm -> receni, ze chci pracovat s tou miniDB
//
//}
