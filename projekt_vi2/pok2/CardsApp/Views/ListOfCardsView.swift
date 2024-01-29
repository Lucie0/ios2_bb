//
//  ListOfCardsView.swift
//  pok2
//
//  Created by Lucie Pacáková on 18.01.2024.
//

import SwiftUI
import RealmSwift
import CoreML
import Vision

struct ListOfCardsView: View {
    @ObservedResults(Card.self, sortDescriptor: SortDescriptor(keyPath: "dateTill", ascending: true))
    var cards
    
    var body: some View {
        NavigationStack {
            List{
                ForEach(cards){ c in
                    CardRow(card: c)
                        .listRowBackground(getColor(card: c))
                        
                }
            }
            .accessibilityIdentifier("ListView_LIST")
            .listRowSpacing(CGFloat(15.0))
            .navigationTitle("Cards")
            .toolbar {
                ToolbarItem(){
                    
                    NavigationLink("New card", destination: AddNewCardView(cards: $cards))
                        .accessibilityIdentifier("ListView_BTN_new_card")
//
//                    Button {
//                        $cards.append(Card())
//                    } label: {
//                        Image(systemName: "plus.circle")
//                    }
                }
            }
            .onAppear(){
                
                // request for user permission
                UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
                            if success {
                                print("All set!")
                            } else if let error = error {
                                print(error.localizedDescription)
                            }
                        }
            }
        }
    }
    
    func getColor(card: Card) -> Color {
//        print(model)

//        let strDate = MyFormatter().itemFormatter.string(from: card.dateTill)
//        print("str: \(strDate)")

//        
//        let date = card.dateTill.formatted(date: .numeric, time: .omitted)
        
//        print(date)
//        print(Date.now.addingTimeInterval(3 * 30 * 24 * 3600))
        
        // na mesic dopredu, na sec
        if (card.dateTill < .now.addingTimeInterval(1 * 31 * 24 * 3600)) {
            return Color.red
            
        } else if (card.dateTill < .now.addingTimeInterval(6 * 31 * 24 * 3600)) { // na sest mesicu dopredu
            return Color.yellow
        } else { // jinak
            return Color.green
        }
    }
}

struct CardRow: View {
    var card: Card
    
    var body: some View {
        
        NavigationLink(destination: DetailOfCardView(card: card)){
            VStack(alignment: .leading) {
                HStack{
                    Text(card.type)
                        .font(.title2)
                }
                
                HStack {
                    Text(card.note)
                    Spacer()
                    Text(MyFormatter().itemFormatter.string(from: card.dateTill))
                }
            }
        }
    }
}


#Preview {
    ListOfCardsView()
}
