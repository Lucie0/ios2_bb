//
//  Location.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 26.09.2023.
//

import Foundation
import RealmSwift

final class Location: Object, ObjectKeyIdentifiable {
    
    @Persisted(primaryKey: true)
    var _id : ObjectId
    
    @Persisted
    var name = "Forest"
    
    // vazba v db
    @Persisted
    var mushrooms = RealmSwift.List<Mushroom>()
    
}
