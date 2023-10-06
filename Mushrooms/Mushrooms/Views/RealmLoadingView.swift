//
//  RealmLoadingView.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 03.10.2023.
//

import SwiftUI
import RealmSwift


struct RealmLoadingView: View {
    // kterou db ma otevrit
//    @AutoOpen(appId: "mushrooms-rvbxg") var openRealm
    @AutoOpen(appId: "application-0-rbbsw") var openRealm // moje
    
    var body: some View {
        switch (openRealm) {
        case .connecting:
            ProgressView("Connecting...")
        
        case .progress(let progress):
            ProgressView(progress)
            
        case .waitingForUser:
            ProgressView("Waiting for user...")
            
        case .open(let realm):
            // do environment promenne injectni realm
            MushroomListView().environment(\.realm, realm)
            
        case .error(let error):
            Text("Opening error: \(error.localizedDescription)")
        }
    }
}

#Preview {
    RealmLoadingView()
}
