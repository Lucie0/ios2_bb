//
//  BirdNode.swift
//  FlappyBird
//
//  Created by Lucie Pacáková on 28.11.2023.
//

import SpriteKit

final class BirdNode: SKSpriteNode {
    init(){
        let textureAtlas = SKTextureAtlas(named: Assets.Textures.bird)
        let textures = textureAtlas
            .textureNames
            .sorted()
            .map {textureAtlas.textureNamed($0)}
        
        super.init(texture: textures.first, color: .clear, size: textures.first?.size() ?? .zero)
        
        zPosition = Layer.bird
        name = NodeName.bird
        
        // restore -- znovuobnoveni animace
        run(.repeatForever(.animate(with: textures, timePerFrame: 0.1, resize: false, restore: true)))
        
        // center: CGPoint(x: size.width/2, y: size.height/2)
        // ^ pote spadne o kosuek niz do basu, protoze ma posunuty anchor
        physicsBody = SKPhysicsBody(rectangleOf: textures.first!.size())
        
        physicsBody?.categoryBitMask = Physics.CategoryBitMask.bird
        physicsBody?.collisionBitMask = Physics.CollisionBitMask.bird
        physicsBody?.contactTestBitMask = Physics.ContactTestBitMask.bird
        
//        physicsBody?.affectedByGravity = false
//        physicsBody?.isDynamic = false
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func flapWings(){
        physicsBody?.applyImpulse(CGVector(dx: 0, dy: size.height * 0.5))
    }
}
