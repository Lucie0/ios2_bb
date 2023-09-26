//
//  Mushroom.swift
//  Mushrooms
//
//  Created by Lucie Pacáková on 26.09.2023.
//

import Foundation
import RealmSwift // kvuli pouziti realmu, pristup k tridam k db

// pro ukladani do realmu je nutne, aby objekty mely sve ID
final class Mushroom: Object, ObjectKeyIdentifiable {
    // persisted -> rika Realmu, ze bude atribut ukladat a spravovat jej
    // atributy bez anotace plne ignoruje
    @Persisted(primaryKey: true)
    var _id : ObjectId
    
    @Persisted
    var name = "Enokitake" // davat vychozi hodnoty

    @Persisted
    var species = "Filiformis"
    
    @Persisted
    var genus = "Flanmulina"
    
    @Persisted
    var family = "Physalacriaceae"
    
    @Persisted
    var isFavorite = false
    
    @Persisted(originProperty: "mushrooms") // nazev, ke ktere ma byt inverzni -- kdo na nas ukazuje (mushrooms z Location)
    var location: LinkingObjects<Location>
}
