//
//  pok2App.swift
//  pok2
//
//  Created by Lucie Pacáková on 27.12.2023.
//


// todo: Notifikace

import SwiftUI
import RealmSwift

//singleton
// pristup k db
var _app: RealmSwift.App? = nil


var app: RealmSwift.App {
    if (_app == nil){
        setenv("REALM_DISABLE_METADATA_ENCRYPTION", "YES", 1)
        _app = RealmSwift.App(id: "application-0-pwtam")
    }
    return _app!
}

@main
struct pok2App: SwiftUI.App {
    var body: some Scene {
        WindowGroup {
            MyContentView(app: app)
        }
    }
}

