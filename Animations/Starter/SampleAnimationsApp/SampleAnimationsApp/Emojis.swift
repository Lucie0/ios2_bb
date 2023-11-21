//
//  Emojis.swift
//  SampleAnimationsApp
//
//  Created by Matej Molnár on 20.11.2023.
//

import Foundation
// casiterable -- abychom se pres ne mohli iterovat
enum Emojis: String, CaseIterable, Identifiable {
    var id: String {
        rawValue
    }
    
    case rick = "Emojis/rick"
    case morty = "Emojis/morty"
    case pickle = "Emojis/pickle"
    case meeseeks = "Emojis/meeseeks"
}
