//
//  GameViewController.swift
//  FlappyBird
//
//  Created by Róbert Oravec on 14.11.2023.
//

import UIKit
import SpriteKit

final class GameViewController: UIViewController {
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
        
        skView.presentScene(GameScene(size: CGSize(width: 288, height: 512)))
    }
}
