//
//  AddPlaceView.swift
//  test1
//
//  Created by Lucie Pacáková on 17.10.2023.
//

import SwiftUI
import RealmSwift

struct AddPlaceView: View {
    @State var measurement: Measurement
    
    @ObservedResults(Measurement.self)
    var measurements
    
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
            
            Form {
                Component(text: $measurement.place, header: "Place")
                Component(text: $measurement.temperature, header: "Temperature")
                Component(text: $measurement.humidity, header: "Humidity")
            }.navigationTitle("New Measurement")
                .toolbar {
                    ToolbarItem(placement:.topBarLeading) {
                        Button {
//                            isPresented = false
                            self.presentationMode.wrappedValue.dismiss()
                        } label: {
                            Text("Cancel")
                        }
                    }
                }
                .navigationBarBackButtonHidden(true)
            
            Button("Save") {
                // todo measurement append
                $measurements.append(measurement)
                self.presentationMode.wrappedValue.dismiss()
            }
            .buttonStyle(.borderedProminent)
//        }
    }
}

struct Component: View {
    
    @Binding var text: String
    var header: String
    
    var body: some View {
        Section {
            TextField("", text: $text)
        } header: {
            Text(header)
        }
    }
}

//#Preview {
//    AddPlaceView()
//}
