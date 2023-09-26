//
//  AddItemView.swift
//  houbyApp
//
//  Created by Lucie Pacáková on 19.09.2023.
//

import SwiftUI

struct AddItemView: View {
    @Environment(\.managedObjectContext) var viewContext
    @Environment(\.presentationMode) var presentationMode
    
    @State var isPhotoLibPresented = false
    
    @State private var newName: String = ""
    @State private var newType: String = ""
    @State private var newPlace: String = ""
    @State private var newImage: UIImage = UIImage()
    
    var body: some View {
        VStack {
            List {
                // poridit obrazek
                Section(header: Text("Obrazek")) {
                    Image(uiImage: self.newImage)
                        .resizable()
                        .clipShape(.circle)
                        .scaledToFill()
                    
                    Button("Vybrat obrázek z galerie") {
                        isPhotoLibPresented.toggle()
                    }
                    .sheet(isPresented: $isPhotoLibPresented){
                        ImagePicker(
                            selectedImage: $newImage,
                            isPickerPresented: $isPhotoLibPresented,
                            sourceType: .photoLibrary
                        )
                    }
                }
                // pole jmeno
                Section(header: Text("Jmeno")){
                    TextField(
                        "Jmeno...",
                        text: $newName
                    )
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .border(.secondary)
                    .padding()
                    .textFieldStyle(.roundedBorder)
                }
                //pole typ
                Section(header: Text("Typ")){
                    TextField(
                        "Typ...",
                        text: $newType
                    )
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .border(.secondary)
                    .padding()
                    .textFieldStyle(.roundedBorder)
                }
                // pole porost
                Section(header: Text("Porost")){
                    TextField(
                        "Porost...",
                        text: $newPlace
                    )
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .border(.secondary)
                    .padding()
                    .textFieldStyle(.roundedBorder)
                }
            }
        }.navigationTitle("Pridat houbu")
            .toolbar {
                // cancel button
//                ToolbarItem(placement: .topBarLeading) {
//                    Text("Cancel")
//                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: save, label: {
                        Text("Save")
                    })
                }
            }
    }
    
    private func save() {
        if (newName != "" && newPlace != "" && newType != "") {
            let newItem = Item(context: viewContext)
            newItem.name = newName
            newItem.type = newType
            newItem.place = newPlace
            newItem.image = newImage.pngData() // ?? UIImage(named: "hrib1")?.pngData()
            
            do {
                try viewContext.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
            self.presentationMode.wrappedValue.dismiss()
        }
    }
}



//#Preview {
//    AddItemView()
//}
