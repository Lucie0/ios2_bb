//
//  BaseNode.swift
//  FlappyBird
//
//  Created by Lucie Pacáková on 28.11.2023.
//

import SpriteKit

final class BaseNode: SKSpriteNode {
    init() {
        let texture = SKTexture(imageNamed: Assets.Textures.base)
        
        super.init(texture: texture, color: .clear, size: texture.size())
        
        zPosition = Layer.base
        name = NodeName.base
        
        // physics
        physicsBody = SKPhysicsBody(rectangleOf: texture.size(), center: CGPoint(x: size.width/2, y: size.height/2))
        
        physicsBody?.categoryBitMask = Physics.CategoryBitMask.base
        physicsBody?.collisionBitMask = Physics.CollisionBitMask.base
        
        // nastaveni pevne polohy basu
        physicsBody?.affectedByGravity = false
        physicsBody?.isDynamic = false
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
