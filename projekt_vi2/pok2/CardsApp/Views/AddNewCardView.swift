//
//  AddNewCardView.swift
//  pok2
//
//  Created by Lucie Pacáková on 18.01.2024.
//

import SwiftUI
import RealmSwift

struct AddNewCardView: View {
    @ObservedResults(Card.self)
    var cards
    
    let dateF = DateFormatter()
    
    @Environment(\.presentationMode) var presentationMode
    @State var errorsEnabled = false
    
    @State private var date = Date()
    
    @State var dateIsPresented = false
    
    @State var type: String = ""
    @State var note = ""
    @State var dateTill = ""
    
    var body: some View {
        Form {
            Section {
                TextField("", text: $type)
            } header: {
                Text("Type")
            } footer: {
                if (type.isEmpty && errorsEnabled){
                    Text("Cannot be empty")
                        .font(.caption)
                        .foregroundStyle(Color.red)
                }
            }
            
            Section {
                TextField("", text: $note)
            } header: {
                Text("Notes")
            }
            
            Section {
                HStack{
//                    Text(date, format: .dateTime.day().month().year())
                    Text("\(MyFormatter().itemFormatter.string(from: date))")
                    Spacer()
                    Button {
                        dateIsPresented.toggle()
                    } label:{
                        Image(systemName:"calendar")
                    }
                }
            }header: {
                Text("Date till")
            } footer: {
                if (date < .now && errorsEnabled){
                    Text("Date must be in future")
                        .font(.caption)
                        .foregroundStyle(Color.red)
                }
            }
            
            //
            if (dateIsPresented) {
                DatePicker(
                    "Start Date",
                    selection: $date,
                    displayedComponents: [.date]
                )
                .datePickerStyle(.graphical)
                .opacity(dateIsPresented ? 1:0)
                
//                Text(date, format: .dateTime.day().month().year())
                //
                
            }
        }
        .navigationTitle("New Card")
        .toolbar {
            ToolbarItem {
                Button {
                    if (type != "" && date > .now) {
                        errorsEnabled = false
                        
                        let card = Card()
                        card.type = type
                        card.note = note
//                        card.dateTill = date.formatted(date: .numeric, time: .omitted)
                        
                        // date to string
//                        dateF.dateFormat = "dd.MM.yyyy"
//                        card.dateTill = dateF.string(from: date)
                        
                        card.dateTill = date
                        $cards.append(card)
                        
                        self.presentationMode.wrappedValue.dismiss()
                    } else {
                        errorsEnabled = true
                    }
                } label: {
                    Text("Save")
                }
            }
        }
        
        Spacer()
        
        Button {
            // todo navigation to scan a card
        } label: {
            Text("Scan a card")
        }
        .padding()
        .background(Color.blue)
        .foregroundColor(.white)
        .clipShape(Capsule())
        .padding()
        
    }
}

#Preview {
    AddNewCardView()
}
