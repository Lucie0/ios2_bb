//
//  ContentView.swift
//  SampleAnimationsApp
//
//  Created by Matej Molnár on 20.11.2023.
//

import SwiftUI
import SpriteKit

struct ContentView: View {
    //toggle
    @State var usesSpriteKit = true
    
    
    
    var body: some View {
        VStack {
            Toggle("Uses SpriteKit", isOn: $usesSpriteKit)
            
            if usesSpriteKit {
                SpriteView(scene: EmojiLoadingScene())
                    .frame(width: 300, height: 300)
            } else {
                EmojiLoadingView()
                    .frame(width: 300, height: 300)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
