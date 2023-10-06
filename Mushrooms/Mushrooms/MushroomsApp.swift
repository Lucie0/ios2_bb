//
//  MushroomsApp.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 26.09.2023.
//

// POZN.:
// potreba povolit device sync -- AppServices ->DeviceSync->Flexible-> zaskrtnout -> priradit DB, pripadne vytvorit (dle nazvu db, v tomto pripade "all-mushrooms"), povolit Sync -> Deploy Changes!!! (nahore modre)
// konrola v app services a pocet spustenych aplikaci
// v DataServices -> Database -> zalozka Collections se ma vyskytovat cluster se zaznamy, ktere jsou ulozeny a syncovany, ALE NENI TOMU TAK!
// KDE najdu data???


import SwiftUI
import RealmSwift


//singleton
// pristup k db
var _app: RealmSwift.App? = nil


var app: RealmSwift.App {
    if (_app == nil){
        setenv("REALM_DISABLE_METADATA_ENCRYPTION", "YES", 1)
//        _app = RealmSwift.App(id: "mushrooms-rvbxg")
        _app = RealmSwift.App(id: "application-0-rbbsw")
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
