//
//  AddNewCardVM.swift
//  pok2
//
//  Created by Pavel Haluza on 19.01.2024.
//

import Foundation
import UserNotifications

class AddNewCardVM : ObservableObject {
    func requestPermissionForNotification() {
        // todo presunout do listofcardVM
    }
    
    func scheduleNotification(
        expiryDate: Date,
        repeats: Bool,
        cardID: UInt64,
        cardType: String,
        expiryDateStr: String,
        timeInterval: Double,
        offsetToNotificate: Double
    ){
        // content
        let content = UNMutableNotificationContent()
        content.title = "\(cardType)"
        content.subtitle = "Card will expires on \(expiryDateStr)"
        content.sound = UNNotificationSound.default
        
        
        let trigger: UNNotificationTrigger
        
        if (timeInterval > 0) {
            trigger = UNTimeIntervalNotificationTrigger(timeInterval: timeInterval, repeats: repeats)
        } else //if (offsetToNotificate != nil)
        {
            // posun o pul roku vzad pro notifikaci -- funguje
            let editedDate = expiryDate.addingTimeInterval(offsetToNotificate)
            let df = DateFormatter()
            df.dateFormat = "dd"
            let day = Int(df.string(from: editedDate))
            df.dateFormat = "MM"
            let month = Int(df.string(from: editedDate))
            df.dateFormat = "yyyy"
            let year = Int(df.string(from: editedDate))
            
            // nastaveni data
            let dateComponents = DateComponents(year: year, month: month, day: day) //, hour:17, minute:30)
            let yourFireDate = Calendar.current.date(from: dateComponents)
            
            let dateCalendar = Calendar.current.dateComponents(Set(arrayLiteral: Calendar.Component.year, Calendar.Component.month, Calendar.Component.day), from: yourFireDate!)
            
            trigger = UNCalendarNotificationTrigger(dateMatching: dateCalendar, repeats: false)
        }
        
        // choose a random identifier
        //                let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        //                        var dateComponents = DateComponents()
        //                        dateComponents.hour = 9
        //                        dateComponents.day = 1
        //                        dateComponents.month
        
        // setting exact date
        
        //                        let dateComponents = DateComponents(year: 2024, month: 01, day: 19, hour:17, minute:30)
    
        // REQUEST
        // let request = UNNotificationRequest(identifier: "\(card.id)", content: content, trigger: trigger)
        let request = UNNotificationRequest(identifier: "\(cardID)", content: content, trigger: trigger)
        // add our notification request
        UNUserNotificationCenter.current().add(request, withCompletionHandler: { error in
            if let error = error {
                //handle error
                print(error.localizedDescription)
            } else {
                //notification set up successfully
                print(request)
            }
        })        
        
    }
    
}
