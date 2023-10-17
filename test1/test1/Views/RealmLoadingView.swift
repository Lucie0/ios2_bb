//
//  RealmLoadingView.swift
//  test1
//
//  Created by Lucie Pacáková on 17.10.2023.
//

import SwiftUI
import RealmSwift

struct RealmLoadingView: View {
    // kterou db ma otevrit
    @AutoOpen(appId: "application-0-pwtam") var openRealm
    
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
            PlacesListView().environment(\.realm, realm)
            
        case .error(let error):
            Text("Opening error: \(error.localizedDescription)")
        }
    }
}

#Preview {
    RealmLoadingView()
}
