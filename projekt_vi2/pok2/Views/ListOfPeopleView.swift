////
////  ListOfPeople.swift
////  pok2
////
////  Created by Lucie Pacáková on 27.12.2023.
////
//
//import SwiftUI
//import RealmSwift
//
//
//struct ListOfPeopleView: View {
//    @ObservedResults(Person.self)
//    var persons
//    
//    
//    var body: some View {
//        NavigationStack {
//            List{
//                ForEach(persons){ person in
//                    PersonRow(person: person)
//                }
//            }
//            .navigationTitle("People")
//            .toolbar {
//                ToolbarItem(){
//                    Button {
//                        $persons.append(Person())
//                    } label: {
//                        Image(systemName: "plus.circle")
//                    }
//                }
//            }
//        }
//    }
//}
//
//struct PersonRow: View {
//    var person: Person
//    
//    var body: some View {
//        NavigationLink(destination: PersonDetailView(person: person)){
//            //            Text("Pokus")
//            HStack{
//                Text(person.name)
//                
//                Spacer()
//                
//                Text("\(person.countOfCoffee)")
//                    .foregroundStyle(.blue)
//            }
//        }
//        .accessibilityIdentifier("personRow")
//    }
//}
//
//#Preview {
//    ListOfPeopleView()
//}
