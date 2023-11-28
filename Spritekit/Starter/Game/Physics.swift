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
    }
}

extension Physics {
    enum CollisionBitMask {
        static let base: UInt32 = Physics.CategoryBitMask.bird
        // bitovy soucet
        static let bird: UInt32 = Physics.CategoryBitMask.base | Physics.CategoryBitMask.sceneBorder
        static let sceneBorder: UInt32 = Physics.CategoryBitMask.bird
    }
}
