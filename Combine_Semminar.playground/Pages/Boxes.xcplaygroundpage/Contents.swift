import Foundation
import Combine

struct Product{
    var name: String
    var weight: Float
}

struct Box{
    var building: String
    var section: String
    var shelf: String?
    var content: [Product]
}

let boxes = [
    Box(building: "A", section: "A01", shelf: "1",
        content: [Product(name: "Channel", weight: 1.2), Product(name: "Hugo Boss", weight: 0.8)]),
    Box(building: "A", section: "A01", shelf: "2",
        content: [Product(name: "Adidas Run", weight: 3.2), Product(name: "Nike Super Extra", weight: 2.8)]),
    Box(building: "A", section: "A01", shelf: nil,
        content: [Product(name: "Nuka Cola", weight: 1.5), Product(name: "Nuka Cola Extra", weight: 1.5)])
]


var cancellables = Set<AnyCancellable>()

let boxesPublisher = boxes.publisher

// nazvy vsech policek
boxesPublisher
//    .filter { $0.shelf != nil }
    .compactMap { $0.shelf } // zahodi vsechny nil hodnoty a zkusi unwrappovat vsechny promenne (optionals)
    .sink(receiveValue: { print($0!) })
    .store(in: &cancellables)

// nil hodnoty aby se nahradily "no shelf"
boxesPublisher
    .compactMap { $0.shelf ?? "no shelf"}
    .sink(receiveValue: { print($0) })
    .store(in: &cancellables)

boxesPublisher
    .map { $0.shelf }
    .replaceNil(with: "no shelf")
    .compactMap{ $0 } // unwrappuj vsechny hodnoty
    .sink(receiveValue: { print($0) })
    .store(in: &cancellables)


// seznam vsech produktu ve vsech boxech
var products = Array<Product>()
boxesPublisher
    .flatMap { $0.content.publisher } // vytvori jeden dlouhy seznam produktu, mergovani fornty
    .filter { $0.weight > 1.0 }
    .sink{ products.append($0) }
    .store(in: &cancellables)


print(products)
