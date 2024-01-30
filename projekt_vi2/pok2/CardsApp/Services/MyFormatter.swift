//
//  DateFormatter.swift
//  pok2
//
//  Created by Lucie Pacáková on 19.01.2024.
//

import Foundation

class MyFormatter : ObservableObject {
    
    let itemFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        //        formatter.dateStyle = .short
        //        formatter.timeStyle = .medium
        dateFormatter.dateFormat = "dd.MM.yyyy"
        dateFormatter.timeZone = TimeZone.current
        dateFormatter.locale = Locale.current
        return dateFormatter
    }()
    
    let isicFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        //        formatter.dateStyle = .short
        //        formatter.timeStyle = .medium
        dateFormatter.dateFormat = "dd/MM/yyyy"
        dateFormatter.timeZone = TimeZone.current
        dateFormatter.locale = Locale.current
        return dateFormatter
    }()
    
    let payCardFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        //        formatter.dateStyle = .short
        //        formatter.timeStyle = .medium
        dateFormatter.dateFormat = "MM/yy"
        dateFormatter.timeZone = TimeZone.current
        dateFormatter.locale = Locale.current
        return dateFormatter
    }()
    
}
