//
//  PipeNode.swift
//  FlappyBird
//
//  Created by Lucie Pacáková on 05.12.2023.
//

import SpriteKit

final class PipeNode: SKNode {
    private let holeHeight: CGFloat // mezera mezi pipes
    let width: CGFloat
        
    
    init(holeHeight: CGFloat) {
        self.holeHeight = holeHeight
        
        let pipeTexture = SKTexture(imageNamed: Assets.Textures.pipe)
        let pipeTextureSize = pipeTexture.size()
        
        self.width = pipeTextureSize.width
        
        super.init()
        
        zPosition = Layer.pipe
        
        let downPipe = createPipe(texture: pipeTexture)
        downPipe.position = CGPoint(x: 0, y: -pipeTextureSize.height * 0.5 - holeHeight * 0.5)
        addChild(downPipe)
        
        let upPipe = createPipe(texture: pipeTexture)
        upPipe.position = CGPoint(x: 0, y: pipeTextureSize.height * 0.5 + holeHeight * 0.5)
        upPipe.zRotation = .pi
        addChild(upPipe)
        
        let holeNode = SKNode()
        holeNode.name = NodeName.pipeHole
        holeNode.physicsBody = SKPhysicsBody(
            rectangleOf: CGSize(
                width: 1,
                height: holeHeight
            )
        )
        holeNode.physicsBody?.categoryBitMask = Physics.CategoryBitMask.pipeHole
        holeNode.physicsBody?.contactTestBitMask = Physics.ContactTestBitMask.pipeHole
        holeNode.physicsBody?.affectedByGravity = false
        holeNode.physicsBody?.isDynamic = false
        addChild(holeNode)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func createPipe(texture: SKTexture) -> SKSpriteNode {
        let pipe = SKSpriteNode(texture: texture)
        
        pipe.name = NodeName.pipe
        
        pipe.physicsBody = SKPhysicsBody(rectangleOf: texture.size())
        
        pipe.physicsBody?.categoryBitMask = Physics.CategoryBitMask.pipe
        pipe.physicsBody?.collisionBitMask = Physics.CollisionBitMask.pipe
        
        pipe.physicsBody?.affectedByGravity = false
        pipe.physicsBody?.isDynamic = false
        
        return pipe
    }
    
    func removeHoleNode(){
        guard let holeNode = children.first(where: { $0.name == NodeName.pipeHole})
        else {
            return
        }
        
        holeNode.removeFromParent()
    }
}

