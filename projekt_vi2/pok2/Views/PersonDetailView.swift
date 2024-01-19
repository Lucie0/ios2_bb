////
////  PersonDetailView.swift
////  pok2
////
////  Created by Lucie Pacáková on 27.12.2023.
////
//
//import SwiftUI
//import RealmSwift
//
//struct PersonDetailView: View {
//    @ObservedRealmObject var person: Person
//    
//    var body: some View {
//        VStack {
//            Text(person.name).font(.largeTitle)
//            Text("\(person.countOfCoffee)")
//                .foregroundStyle(.blue)
//                .accessibilityIdentifier("label")
//            Button{
//            // nothing
//            } label: {
//                Text("\(person.countOfCoffee)")
//                    .foregroundStyle(.white)
//            }
//                .accessibilityIdentifier("labelButton")
//            
//            
//            Spacer()
//            
//            Button {
//                // todo increment count of coffee
////                person.countOfCoffee += 1
//                
//                print("EDIT PERSON")
//                
//                if let editablePerson = person.thaw() {
//                    // vytahnuti db z objektu, ktery editujeme
//                    if let realm = editablePerson.realm {
//                        // upravovani objektu -- muze se nepovest
//                        do {
//                            try realm.write{
//                                editablePerson.countOfCoffee += 1
////                                print("Print \(editablePerson)")
////                                realm.delete(editablePerson)
////                                editablePerson.countOfCoffee += 1
////                                realm.add(editablePerson)
////                                
////                                
////                                 navigation back po smazani
////                                self.presentationMode.wrappedValue.dismiss()
//                            }
//                        } catch {
////                            // todo osetreni catch
//                        }
//                    } else {
////                        //
//                    }
//                } else {
////                    //
//                }
//                
//            } label: {
//                Text("Next coffee")
//            }
//            .padding()
//            .background(Color.blue)
//            .foregroundColor(.white)
//            .clipShape(Capsule())
//            .accessibilityIdentifier("nextCoffeeButton")
//        }
//    }
//}
//
//#Preview {
//    PersonDetailView(person: Person())
//}
