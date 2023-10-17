//
//  PlacesListView.swift
//  test1
//
//  Created by Lucie Pacáková on 17.10.2023.
//

import SwiftUI
import RealmSwift

struct PlacesListView: View {
    @ObservedResults(Measurement.self)
    var measurements
    
    var newMeasurement: Measurement = Measurement()
    
    var body: some View {
        
        NavigationStack{
            List {
                ForEach(measurements) { m in
                    MyRow(measurement: m)
                }
            }
            .navigationTitle("Measurements")
            .toolbar{
//                                ToolbarItem(){
//                                    Button {
//                                        $measurements.append(Measurement())
//                                    } label: {
//                                        Image(systemName: "plus.circle")
//                                    }
//                                }
                
                ToolbarItem(){
                    NavigationLink(destination: AddPlaceView(measurement: newMeasurement)){
                        Image(systemName: "plus")
//                        Button {
//                            //navigate to add place screen
//                            //                        AddPlaceView(hum:.constant(""), isPresented: .constant(true))
//                            //                        AddPlaceView(measurement: newMeasurement)
//                            //                        AddPlaceView()
////                            NavigationLink(destionation: AddPlaceView()) { }
//                        } label: {
//                            Image(systemName: "plus")
//                            
//                        }
                    }
                    
                }
            }
        }
    }
    
}

struct MyRow: View {
    @ObservedRealmObject
    var measurement: Measurement
    
    var body: some View {
        HStack {
            Text(measurement.place)
            
            Spacer()
            
            VStack {
                Text("\(measurement.temperature) °C")
                Text("\(measurement.humidity) %")
            }
        }
    }
    
}

//#Preview {
//    var ms = Array<Measurement>()
//    ms.append(Measurement())
//    ms.append(Measurement())
//    ms.append(Measurement())
//    PlacesListView(measurements:ms)
//}
