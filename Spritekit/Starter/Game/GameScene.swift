//
//  GameScene.swift
//  FlappyBird
//
//  Created by Lucie Pacáková on 28.11.2023.
//

import SpriteKit

final class GameScene: SKScene {
    private var bird: BirdNode!

    
    override func willMove(from view: SKView) {
        super.willMove(from: view)
        
        // prizpusobeni se velikosti obrazovky
        scaleMode = .aspectFill
        
    }
    
    override func didMove(to view: SKView) {
        super.didMove(to: view)
        
        let background = BackgroundNode()
        let base = BaseNode()

        bird = BirdNode()
        let topNode = TopNode(width: size.width)
        //        let getReady = GetReadyNode()
        
        addChild(background)
        // posunuti do obrazovky, prenastaveni kotvy obrazku
        background.anchorPoint = .zero
        
        addChild(base)
        base.anchorPoint = .zero
        base.position = CGPoint(x: 0, y: -30)
//        base.anchorPoint.y += CGFloat(0.1)
        
//        addChild(getReady)
//        getReady.position = CGPoint(x: size.width/2, y: size.height/2)
        
        addChild(bird)
        bird.position = CGPoint(x: size.width/2, y: size.height/2)
        
        addChild(topNode)
        topNode.position = CGPoint(x: size.width/2, y: size.height-10)
        
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        bird.flapWings()
    }
    
    
}
