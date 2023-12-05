//
//  GameScene.swift
//  FlappyBird
//
//  Created by Lucie Pacáková on 28.11.2023.
//

import SpriteKit
import GameplayKit

final class GameScene: SKScene {
    private var bird: BirdNode!
    private var base: BaseNode!
    
    private let gameState: GKStateMachine
    
    init (gameState: GKStateMachine, size: CGSize) {
        self.gameState = gameState
        super.init(size: size)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func willMove(from view: SKView) {
        super.willMove(from: view)
        
        // prizpusobeni se velikosti obrazovky
        scaleMode = .aspectFill
        
    }
    
    override func didMove(to view: SKView) {
        super.didMove(to: view)
        
        physicsWorld.contactDelegate = self
        
        let background = BackgroundNode()
        base = BaseNode()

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
        
        spawnNode()
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        bird.flapWings()
    }
    
    func spawnNode(){
        let holeHeight = bird.size.height * 5
        
        let lastPipeYPosition = children.filter { $0 is PipeNode}
            .last?
            .position.y ?? size.height * 0.5
        
        let randomOffset = CGFloat.random(in: -100...100)
        let topYOffsetTreshold = size.height - holeHeight
        let bottomYOffsetTreshold = holeHeight + base.size.height + base.position.y
        
        let pipeYPosition: CGFloat = {
            let pipeYPosition = lastPipeYPosition + randomOffset
            if pipeYPosition > topYOffsetTreshold || pipeYPosition < bottomYOffsetTreshold {
                return lastPipeYPosition - randomOffset
            } else {
                return pipeYPosition
            }
        }()
        //size.height * 0.5
        
        let pipe = PipeNode(holeHeight: holeHeight)
        pipe.position = CGPoint(
            x: size.width + pipe.width * 0.5, // -> mimo obrazovku
            y: pipeYPosition
        )
        
        addChild(pipe)
        
        pipe.run(
            .group([
                .sequence([
                    .move(
                        to: CGPoint(
                            x: -pipe.width * 0.5,
                            y: pipeYPosition
                        ),
                        duration: 6
                    ),
                    .removeFromParent()
                ]),
                .sequence([
                    .wait(forDuration:3),
                    .run { [weak self] in
                        self?.spawnNode() }
                ])
            ])
        )
    }
    
    func increaseScore(node: SKNode?) {
        guard
            let pipe = node?.parent as? PipeNode,
            let state = gameState.currentState as? GameStateRunning
        else {
            return
        }
        
        pipe.removeHoleNode()
        state.updateScore()
                
    }
}


extension GameScene: SKPhysicsContactDelegate {
    func didBegin(_ contact: SKPhysicsContact) {
        guard gameState.currentState is GameStateRunning else {
            return
        }
        
        let contactBody: SKPhysicsBody = {
            if contact.bodyA.node is BirdNode {
                return contact.bodyB
            } else {
                return contact.bodyA
            }
        }()
        
        switch(contactBody.node?.name){
        case NodeName.pipeHole:
            increaseScore(node: contactBody.node)
        default:
            break
        }
        
        print("Contact begin")
    }
}
