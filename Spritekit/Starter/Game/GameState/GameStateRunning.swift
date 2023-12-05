//
//  GameStateRunning.swift
//  FlappyBird
//
//  Created by Lucie Pacáková on 05.12.2023.
//

import GameplayKit

final class GameStateRunning: GKState {
    private(set) var score = 0
    
    override func didEnter(from previousState: GKState?) {
        super.didEnter(from: previousState)
        print("[GAME STATE] Running")
    }
    
    override func willExit(to nextState: GKState) {
        super.willExit(to: nextState)
        
        score = 0
    }
    
    override func isValidNextState(_ stateClass: AnyClass) -> Bool {
        stateClass is GameStateFinished.Type
    }
    
    func updateScore(){
        score += 1
        print("Score: \(score)")
    }
}
