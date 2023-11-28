//
//  GetReadyNode.swift
//  FlappyBird
//
//  Created by Lucie Pacáková on 28.11.2023.
//

import SpriteKit

final class GetReadyNode: SKSpriteNode {
    init() {
        let texture = SKTexture(imageNamed: Assets.Textures.getReady)
        super.init(texture: texture, color: .clear, size: texture.size())
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
