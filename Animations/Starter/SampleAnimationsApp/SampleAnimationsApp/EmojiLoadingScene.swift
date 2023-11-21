//
//  EmojiLoadingScene.swift
//  SampleAnimationsApp
//
//  Created by Lucie Pacáková on 21.11.2023.
//

import SpriteKit
import SwiftUI

class EmojiLoadingScene: SKScene {
    let imageNames = Emojis.allCases.map { $0.rawValue}
    
    // fce se zavola, kdyz je scena pridana do nejakeho view
    override func didMove(to view: SKView) {
        backgroundColor = .white
        
        setupEmojis()
        startAnimation()
    }
    
    func setupEmojis() {
        for (index, name) in imageNames.enumerated() {
            let node = SKSpriteNode(imageNamed: name)
            node.size = CGSize(width: 0.25, height: 0.25)
            node.position.x = CGFloat(index) * 0.25 + 0.125
            node.position.y = 0.5
            addChild(node)
        }
        
//        for (index, name) in imageNames.enumerated() {
//            let node = SKSpriteNode(imageNamed: name)
//            node.size = CGSize(width: 0.25, height: 0.25)
//            var x, y = 0
//            node.position.x = CGFloat(index)*0.25 + 0.125
//            node.position.y = CGFloat(index)*0.25 + 0.125
//            addChild(node)
//        }
        
    }
    
    func startAnimation() {
        // animace se spousti pro kazdy node zvlast
        for (index, node) in children.enumerated() {
            node.run(
                .sequence([
                    .wait(forDuration: Double(index) * 0.2),
                    .repeatForever(
                        .sequence([
                            .group([
                                .rotate(byAngle: .pi * 2, duration: 0.6),
                                .sequence([
                                    .scale(to: 1.5, duration: 0.3),
                                    .scale(to: 1, duration: 0.3),
                                ])
                            ]),
                            .wait(forDuration: 0.6)
                        ])
                    )
                ])
            )
        }
    }
}

#Preview {
    SpriteView(scene: EmojiLoadingScene())
        .frame(width: 300, height: 300)
}
