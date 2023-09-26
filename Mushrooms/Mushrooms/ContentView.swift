//
//  ContentView.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 26.09.2023.
//

import SwiftUI
import RealmSwift

struct ContentView: View {
    @ObservedResults(Mushroom.self) // chceme vytahnout entitu Mushroom
    var mushrooms
    
    var body: some View {
//        VStack {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            Text("Hello, world!")
//        }
//        .padding()
        if !mushrooms.isEmpty {
            MushroomListView()
        } else {
            // placeholder nebo preview
            ProgressView()
                .onAppear(){
                    $mushrooms.append(Mushroom())
                }
        }
    }
}

#Preview {
    // inicalizace mistniho realmu
    // k vytvoreni entity s konfiguraci
    var previewConf = Realm.Configuration.defaultConfiguration
    
    // upraveni konf -- vytvoreni DB pouze in memory, zadan jeji nazev
    previewConf.inMemoryIdentifier = "Preview"
    
    // vytvoreni db
    let realm = try! Realm(configuration: previewConf)
    
    //vraceni objektu typu Mushroom
    let mushrooms = realm.objects(Mushroom.self)
    
    if mushrooms.isEmpty {
        // kdyz ma delat zmeny v objektech, musi byt v modu write
        try? realm.write{
            realm.add(Mushroom())
//            realm.add(Mushroom())
//            realm.add(Mushroom())
        }
        // todo catch
    }
    return ContentView()
        .environment(\.realm, realm) // do globalni promenne realm uloz realm -> receni, ze chci pracovat s tou miniDB

}
