import Foundation
import Combine

var temperatures: [Float] = []

for _ in 0...100 {
    temperatures.append(Float.random(in: -50...50))
}

var cancellable = Set<AnyCancellable>()
let temperaturesPublisher = temperatures.publisher
// vypiseme max teplotu
temperaturesPublisher
//    .print()
    .max ()//  return  $0 < $1
    .sink { print($0) }
    .store(in: &cancellable)
