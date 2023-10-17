//
//  test1App.swift
//  test1
//
//  Created by Lucie Pacáková on 17.10.2023.
//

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
struct MushroomsApp: SwiftUI.App {
    var body: some Scene {
        WindowGroup {
            ContentView(app: app)
        }
    }
}
