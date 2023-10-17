//
//  Measurement.swift
//  test1
//
//  Created by Lucie Pacáková on 17.10.2023.
//

import Foundation
import RealmSwift

final class Measurement: Object, ObjectKeyIdentifiable {
    
    @Persisted(primaryKey: true)
    var _id: ObjectId
    
    @Persisted
    var place: String //= "Brno"
    
    @Persisted
    var temperature: String //= "30.5"
    
    @Persisted
    var humidity: String //= "35"
}
