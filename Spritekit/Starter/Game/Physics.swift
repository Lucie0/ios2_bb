//
//  Physics.swift
//  FlappyBird
//
//  Created by Lucie Pacáková on 28.11.2023.
//

enum Physics {
    
}

extension Physics {
    enum CategoryBitMask {
        static let base: UInt32 = 0b1
        static let bird: UInt32 = 0b10
        static let sceneBorder: UInt32 = 0b100
        static let pipe: UInt32 = 0b1000
        static let pipeHole: UInt32 = 0b10000
    }
}

extension Physics {
    enum CollisionBitMask {
        static let base: UInt32 = Physics.CategoryBitMask.bird
        // bitovy soucet
        static let bird: UInt32 = Physics.CategoryBitMask.base | Physics.CategoryBitMask.sceneBorder | Physics.CategoryBitMask.pipe
        static let sceneBorder: UInt32 = Physics.CategoryBitMask.bird
        static let pipe: UInt32 = Physics.CategoryBitMask.bird
    }
}

extension Physics {
    enum ContactTestBitMask {
        static let bird = Physics.CategoryBitMask.pipeHole
        static let pipeHole = Physics.CategoryBitMask.bird
    }
}
