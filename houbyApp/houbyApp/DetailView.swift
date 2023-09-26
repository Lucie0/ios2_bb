//
//  DetailView.swift
//  houbyApp
//
//  Created by Lucie Pacáková on 19.09.2023.
//

import SwiftUI

struct DetailView: View {
    @Environment(\.managedObjectContext) private var viewContext
    let myItem: Item
    
    var body: some View {
        NavigationView {
            VStack {
                // obrazek
                Image(uiImage: UIImage(named: "hrib1") ?? UIImage())
                    .resizable()
                    .scaledToFit()
                    .edgesIgnoringSafeArea(.bottom)
                    .clipShape(Circle())
                    .padding(10)
                // pole typ
                List {
                    Section(header: Text("Typ")) {
                        Text("\(myItem.type ?? "")") // tdoo typ houby z itemu
                    }
                    // pole porost
                    Section(header: Text("Porost")) {
                        Text("\(myItem.place ?? "")") // todo porost z itemu
                    }
                }
            }
        }.navigationTitle("\(myItem.name ?? "")") // todo jmeno houby z itemu
    }
}

//#Preview {
//    DetailView()
//}
