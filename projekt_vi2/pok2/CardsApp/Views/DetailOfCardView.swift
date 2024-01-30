//
//  DetailOfCardView.swift
//  pok2
//
//  Created by Lucie Pacáková on 18.01.2024.
//

import SwiftUI
import RealmSwift

struct DetailOfCardView: View {
    @ObservedRealmObject var card: Card
    
    @Environment(\.presentationMode) var presentationMode
    
    @State var errorsEnabled = false
    
    @State private var date = Date()
    @State var dateIsPresented = false
    
    @State var type: String = ""
    @State var note = ""
    @State var dateTill = ""
    
    @StateObject var viewModel = AddNewCardVM()

    var body: some View {
        NavigationView{
            
            Form {
                Section {
                    TextField("", text: $card.type)
                } header: {
                    Text("Type")
                }
//                } footer: {
//                    if (type.isEmpty && errorsEnabled){
//                        Text("Cannot be empty")
//                            .font(.caption)
//                            .foregroundStyle(.red)
//                    }
//                }
                
                Section {
                    TextField("", text: $card.note)
                } header: {
                    Text("Notes")
                }
                
                Section {
                    HStack{
                        Text("\(MyFormatter().itemFormatter.string(from: card.dateTill))")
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
                        Text("Date should be in future")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                }
                
                //
                if (dateIsPresented) {
                    DatePicker(
                        "Start Date",
                        selection: $card.dateTill,
                        displayedComponents: [.date]
                    )
                    .datePickerStyle(.graphical)
                    .opacity(dateIsPresented ? 1:0)
                }
                
            }
        }
        .navigationTitle("Detail of Card")
        .toolbar {
            ToolbarItem {
//                //                ToolbarItem {
//                Button {
//                    if (type != "" && date > Date.now) {
//                        errorsEnabled = false
//                        
//                        let card = Card()
//                        card.type = type
//                        card.note = note
//                        card.dateTill = date
//                        //                        $cards./*append*/(card)
//                        
//                        // naplanovani pul roku dopredu
//                        viewModel.scheduleNotification(
//                            expiryDate: card.dateTill,
//                            repeats: false,
//                            cardID: card.id,
//                            cardType: card.type,
//                            expiryDateStr: MyFormatter().itemFormatter.string(from: card.dateTill),
//                            timeInterval: -1,
//                            offsetToNotificate: -6*30*24*3600)
//                        
//                        // naplanovani o mesic dopredu
//                        viewModel.scheduleNotification(
//                            expiryDate: card.dateTill,
//                            repeats: false,
//                            cardID: card.id,
//                            cardType: card.type,
//                            expiryDateStr: MyFormatter().itemFormatter.string(from: card.dateTill),
//                            timeInterval: -1,
//                            offsetToNotificate: -1*30*24*3600)
//                        
//                        self.presentationMode.wrappedValue.dismiss()
//                    } else {
//                        errorsEnabled = true
//                    }
//                } label: {
//                    Text("Save")
//                }
                
                // delete button
                Button {
                    // todo delete card from list
                    if let editableCard = card.thaw() {
                        // vytahnuti db z objektu, ktery editujeme
                        if let realm = editableCard.realm {
                            // upravovani objektu -- muze se nepovest
                            do {
                                try realm.write{
                                    realm.delete(editableCard)
                                    // navigation back po smazani
                                    self.presentationMode.wrappedValue.dismiss()
                                }
                            } catch {
                                // todo osetreni catch
                            }
                        } else {
                            //
                        }
                    } else {
                        //
                    }
                } label: {
                    Text("Delete")
                }
            }
        }
    }
}

#Preview {
    DetailOfCardView(card: Card())
}
