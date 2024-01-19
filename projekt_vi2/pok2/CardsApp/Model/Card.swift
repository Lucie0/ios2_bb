//
//  Card.swift
//  pok2
//
//  Created by Lucie Pacáková on 18.01.2024.
//

import Foundation
import RealmSwift

final class Card : Object, ObjectKeyIdentifiable {
    
    @Persisted(primaryKey: true)
    var _id : ObjectId
    
    //    @Persisted
    //    var name: String = "Anna"
    
    @Persisted
    var type: String //= "Ridicsky prukaz"
    
    @Persisted
    var note: String //= "Poznamka poznamka poznakmnka"
    
    @Persisted
//    var dateTill: String //= "01.01.2000"
    var dateTill: Date //= "01.01.2000" 
    
}
