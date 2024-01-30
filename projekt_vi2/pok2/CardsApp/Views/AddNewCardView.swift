//
//  AddNewCardView.swift
//  pok2
//
//  Created by Lucie Pacáková on 18.01.2024.
//

import SwiftUI
import RealmSwift
import CoreML


struct AddNewCardView: View {
    @ObservedResults(Card.self)
    var cards
    
    // photo
    @State private var recognizedText = "Tap button to start scanning"
    @State private var showingScanningView = false
    // end photo
    
    var mockPrukaz = """
   CESKA REPUBLIKA
   OBCANSKY PRÜKAZ
   JMENO
   PLATNOST DO / EXPIRY
   29.05.2025
   """
    
    var mockISIC = """
   ISIC
   OBCANSK7 PRÜKAZ
   JMENO
   PLATNOST DO / EXPIRY
   TO 05/2027
   """
    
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
//                Text(recognizedText.applyingTransform(.stripDiacritics, reverse: false)!)
//                Text(type)
//                Text(dateTill)

                Section {
                    TextField("", text: $type)
                } header: {
                    Text("Type")
                } footer: {
                    if (type.isEmpty && errorsEnabled){
                        Text("Cannot be empty")
                            .font(.caption)
                            .foregroundStyle(.red)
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
                        Text("Date should be in future")
                            .font(.caption)
                            .foregroundStyle(.red)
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
            .accessibilityIdentifier("DetailView_FORM")
            
        }
        .navigationTitle("New Card")
        // photo
        .sheet(isPresented: $showingScanningView) {
            ScanDocumentView(recognizedText: self.$recognizedText, type: self.$type, dateTill: self.$dateTill, date: self.$date)
        }
        // end photo
        .toolbar {
            
            ToolbarItem {
                Button {
                    if (type != "" && date > Date.now) {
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
                        
                        // naplanovani pul roku dopredu
                        viewModel.scheduleNotification(
                            expiryDate: card.dateTill,
                            repeats: false,
                            cardID: card.id,
                            cardType: card.type,
                            expiryDateStr: MyFormatter().itemFormatter.string(from: card.dateTill),
                            timeInterval: -1,
                            offsetToNotificate: -6*30*24*3600)
                        
                        // naplanovani o mesic dopredu
                        viewModel.scheduleNotification(
                            expiryDate: card.dateTill,
                            repeats: false,
                            cardID: card.id,
                            cardType: card.type,
                            expiryDateStr: MyFormatter().itemFormatter.string(from: card.dateTill),
                            timeInterval: -1,
                            offsetToNotificate: -1*30*24*3600)
                        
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
        
        
//        NavigationLink(destination: PhotoContentView(), label: {
//            Text("Scan a card -- photo View")
//                .padding()
//                .background(Color.blue)
//                .foregroundColor(.white)
//                .clipShape(Capsule())
//                .padding()
//        })
        

//        Button(action: {
//            recognizedText = mockISIC
//            let result = recognize(recognizedText: recognizedText)
//            type = result[0]
//            print("01/" + result[1])
//            date = MyFormatter().isicFormatter.date(from:"01/" + result[1])!
//            print(recognizedText)
//            print(result)
//        }, label:
//                {
//            Text("ISIC")
//        })
//        
//        Button(action: {
//            recognizedText = mockPrukaz
//            let result = recognize(recognizedText: recognizedText)
//            type = result[0]
//            date = MyFormatter().itemFormatter.date(from:result[1]) ?? .now
//            print(recognizedText)
//            print(result)
//        }, label:
//                {
//            Text("Prukaz")
//        })
        
        // photo
        Button(action: {
            self.showingScanningView = true
        }) {
            Text("Start Scanning")
        }
        .padding()
        .foregroundColor(.white)
        .background(Capsule().fill(Color.blue))
        // end photo
    }
    
    
//    func recognize(recognizedText: String, type: Binding<String>, dateTill: String){
////        @State var type: String
//        
//        if let isic = recognizedText.range(of: "ISIC", options: .regularExpression){
//            //        Text(recognizedText[isic.lowerBound..<isic.upperBound])
//            if let date = recognizedText.range(of: "to [0-9]{2}/[0-9]{4}", options: .regularExpression) {
//                type = String(recognizedText[date.lowerBound..<date.upperBound])
////                Text("Date: " + type)
//                
//            }
//        } else {
////            Text("No ISIC")
//        }
//        
//        if let prukaz = recognizedText.range(of: "\n[A-Z]* PR.KAZ", options: .regularExpression){
////            Text(recognizedText[prukaz.lowerBound..<prukaz.upperBound])
//            if let date = recognizedText.range(of:  "(PLATNOST DO|EXPIRY) *\n *[0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", options: .regularExpression){
//                let dateNew = recognizedText[date.lowerBound..<date.upperBound].range(of: " *[0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", options: .regularExpression)
//                
////                Text("Date: " + recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])
//            }
//        } else {
////            Text("No ID card")
//        }
//    }
    
    func recognize(recognizedText: String) -> [String] {
        if let isic = recognizedText.range(of: "ISIC", options: .regularExpression){
            print("***ISIC")
//            Text(recognizedText[isic.lowerBound..<isic.upperBound])
            if let date = recognizedText.range(of: "TO [0-9]{2}/[0-9]{4}", options: .regularExpression) {
//                type = String(recognizedText[date.lowerBound..<date.upperBound])
                let dateNew = recognizedText[date.lowerBound..<date.upperBound].range(of: "[0-9]{2}/[0-9]{4}", options: .regularExpression)
                print("*** date isic")
                return [String(recognizedText[isic.lowerBound..<isic.upperBound]), String(recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])]
//                Text("Date: " + $type)

            }
        } else {
//            Text("No ISIC")
        }
        
        if let prukaz = recognizedText.range(of: "[A-Z]* PR.KAZ", options: .regularExpression){
            print("***PRUKAZ")
//            Text(recognizedText[prukaz.lowerBound..<prukaz.upperBound])
            if let date = recognizedText.range(of:  "(PLATNOST DO|EXPIRY) *\n *[0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", options: .regularExpression){
                 let dateNew = recognizedText[date.lowerBound..<date.upperBound].range(of: " *[0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", options: .regularExpression)
                
                return [String(recognizedText[prukaz.lowerBound..<prukaz.upperBound]), String(recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])]
//                Text("Date: " + recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])
            }
        } else {
//            Text("No ID card")
        }
        
        return ["no", "no"]
        
    }
}

#Preview {
    AddNewCardView()
}
