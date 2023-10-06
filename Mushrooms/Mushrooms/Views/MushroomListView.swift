//
//  MushroomListView.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 26.09.2023.
//

import SwiftUI
import RealmSwift
import Toast

//preview: Option + Command + Enter

struct MushroomListView: View {
    @ObservedResults(Mushroom.self) // chceme vytahnout entitu Mushroom
    var mushrooms
    
    @StateObject var authManager = AuthManager()
    
    let toast = Toast.text("Log out was succesfull")
    
    var body: some View {
        // obalka
        NavigationStack {
            
            List {
                ForEach(mushrooms) { mushroom in
                    MushroomRow(mushroom: mushroom)
                }
            }
            .navigationTitle(Text("Mushrooms"))
            .toolbar {
                ToolbarItem(){
                    
                    Button {
                        $mushrooms.append(Mushroom())
                    } label: {
                        Image(systemName: "plus.circle")
                    }
                }
                
                ToolbarItem(placement: .topBarLeading){
                    Button {
                        authManager.logout()
                        toast.show()
                    } label: {
                        Text("Log out")
                    }
                }
            }
        }
        
    }
}

struct MushroomRow: View {
    @ObservedRealmObject
    var mushroom: Mushroom
    
    var body: some View {
        NavigationLink(destination: MushroomDetailView(mushroom: mushroom)){ // todo add param mushroom
                Text(mushroom.name)
//                Text("mushroom.name")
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
        do {
            try? realm.write{
                realm.add(Mushroom())
                //            realm.add(Mushroom())
                //            realm.add(Mushroom())
            } // todo catch
        } catch {
            print("")
        }
    }
    
    return MushroomListView()
        .environment(\.realm, realm) // do globalni promenne realm uloz realm -> receni, ze chci pracovat s tou miniDB
}

