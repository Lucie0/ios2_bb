//
//  GameStateFinished.swift
//  FlappyBird
//
//  Created by Lucie Pacáková on 05.12.2023.
//

import GameplayKit

final class GameStateFinished: GKState {
    override func didEnter(from previousState: GKState?) {
        super.didEnter(from: previousState)
        
        print("[GAME STATE] Finished")
    }
}
