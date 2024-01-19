//
//  Person.swift
//  pok2
//
//  Created by Lucie Pacáková on 27.12.2023.
//

import Foundation
import RealmSwift

final class Person : Object, ObjectKeyIdentifiable {
    
    @Persisted(primaryKey: true)
    var _id : ObjectId
    
    @Persisted
    var name: String = "Anna"
    
    @Persisted
    var countOfCoffee: Int = 0
    
}
