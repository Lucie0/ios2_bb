//
//  EmojiLoadingView.swift
//  SampleAnimationsApp
//
//  Created by Lucie Pacáková on 21.11.2023.
//

import Foundation
import SwiftUI


struct EmojiLoadingView: View {
    var emojisNames =  Emojis.allCases.map{ $0.rawValue }
    
    var body: some View {
        HStack{
//            Image(Emojis.rick.rawValue)
            
            ForEach(emojisNames.indices, id:\.self) {index in
                Emoji(name: emojisNames[index], delay: 0.2 * Double(index))
            }
        }
    }
}

struct Emoji: View {
    let name: String
    let delay: Double
    
    @State var progress: Double = 0
    
//    @State var degrees: Double = 0
//    @State var scale: Double = 1
    
    var body: some View {
        Image(name)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .modifier(RotationAndScaleModifier(progress: progress))
//            .rotationEffect(.degrees(degrees))
//            .scaleEffect(scale)
            .onAppear {
                withAnimation(
                    .linear(duration: 0.6)
                    .delay(0.6)
                    .repeatForever(autoreverses:false)
                    .delay(delay)
                ) {
                  progress = 1
                }
//                withAnimation(
//                    .linear(duration: 0.6)
//                    .repeatForever()
//                    .delay(0.6)){
//                        scale = 1.5
//                }
            }
    }
}

struct RotationAndScaleModifier: ViewModifier, Animatable {
    var animatableData: Double {
        get { progress }
        set { progress = newValue }
    }
    var progress: Double
    
    var degrees: Double {
        -360 * progress
    }
    var scale: Double {
        if (progress < 0.5) {
            return 1 + progress
        } else {
            return 2 - progress
        }
    }

    func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(degrees))
            .scaleEffect(scale)
    }
}

#Preview {
    EmojiLoadingView()
}
