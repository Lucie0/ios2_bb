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

    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    DetailOfCardView(card: Card())
}
