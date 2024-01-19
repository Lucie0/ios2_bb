////
////  ContentView.swift
////  pok2
////
////  Created by Lucie Pacáková on 27.12.2023.
////
//
//import SwiftUI
//import RealmSwift
//
//struct ContentView: View {
//    @ObservedObject var app: RealmSwift.App
//    
//    var body: some View {
//        // prihlaseny uzivatel?
//        if let user = self.app.currentUser {
//            
//            // mame uzivatele
//            // jestlize user ma zapnutou flexibleSync
//            let config = user.flexibleSyncConfiguration(initialSubscriptions: { subs in
//                
//                // mas subs na downloading hub?
//                if let foundSubscription = subs.first(named: "all-persons") {
//                    
//                    // subs je nadefinovana
//                    // zaktualizuj vsechny entity Person, ke kterym mas pristup
//                    foundSubscription.updateQuery(toType: Person.self)
//                } else {
//                    // subs neni -> pridat
//                    subs.append(QuerySubscription<Person>(name: "all-persons"))
//                }
//            }, rerunOnOpen: true)
//            
//            // Loading view -- data/progressBar/...
//            RealmLoadingView()
//                .environment(\.realmConfiguration, config)
//            
//        } else {
//            LoginView()
//        }
//    }
//}
//
////struct ContentView: View {
////    var body: some View {
////        VStack {
////            Image(systemName: "globe")
////                .imageScale(.large)
////                .foregroundStyle(.tint)
////            Text("Hello, world!")
////        }
////        .padding()
////    }
////}
//
////#Preview {
////    ContentView()
////}
