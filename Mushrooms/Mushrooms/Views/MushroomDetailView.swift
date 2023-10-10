//
//  MushroomDetailView.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 26.09.2023.
//

import SwiftUI
import RealmSwift

struct MushroomDetailView: View {
    @ObservedRealmObject
    var mushroom: Mushroom
    
    @Environment(\.presentationMode) var presentationMode

    
    var body: some View {
        Form {
            Section {
                TextField("", text: $mushroom.name)
            } header: {
                Text("Name")
            }
            
            Section {
                TextField("", text: $mushroom.species)
            } header: {
                Text("Species")
            }
            
            Section {
                TextField("", text: $mushroom.family)
            } header: {
                Text("Family")
            }
        }
        .navigationTitle(mushroom.name)
        .toolbar {
            ToolbarItem {
                Button {
                    // pridat do oblibenych
                } label: {
                    Image(systemName: "heart")
                }
            }
            
            ToolbarItem {
                Button {
                    // roztaj rozmrazeni objektu -> muzeme ho zacit mazat
                    if let editableMushroom = mushroom.thaw() {
                        // vytahnuti db z objektu, ktery editujeme
                        if let realm = editableMushroom.realm {
                            // upravovani objektu -- muze se nepovest
                            do {
                                try realm.write{
                                    realm.delete(editableMushroom)
                                    // navigation back po smazani
                                    self.presentationMode.wrappedValue.dismiss()
                                }
                            } catch {
                                // todo osetreni catch
                            }
                        } else {
                            //
                        }
                    } else {
                        //
                    }
                } label: {
                    Image(systemName: "trash")
                }
            }
        }
//        List {
//            Text(mushroom.species)
//            Text(mushroom.genus)
//            Text(mushroom.family)
//        }
//        .navigationTitle(mushroom.name)
//        .toolbar {
////            Button {
//                ToolbarItem{
//                    Image(systemName: "heart")
////                }
//            }
//        }
    }
}

#Preview {
    NavigationStack {
        MushroomDetailView(mushroom: Mushroom())
    }
}
