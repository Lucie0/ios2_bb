//
//  GameViewController.swift
//  FlappyBird
//
//  Created by Róbert Oravec on 14.11.2023.
//

import UIKit
import SpriteKit
import GameplayKit

final class GameViewController: UIViewController {
    private let gameState = GKStateMachine(states: [
        GameStateRunning(),
        GameStateFinished()
    ])
    //computed property
    private var skView: SKView {
        view as! SKView
    }
    
    override func loadView() {
        view = SKView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // zobrazeni obdelniku kolem elementu
        skView.showsPhysics = true
        
        gameState.enter(GameStateRunning.self)
        
        skView.presentScene(GameScene(gameState: gameState, size: CGSize(width: 288, height: 512)))
    }
}
