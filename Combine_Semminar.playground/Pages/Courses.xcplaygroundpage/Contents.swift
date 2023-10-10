import Foundation
import Combine

enum Level{
	case Bc, MSc, PhD
}

struct Course{
	var name: String
	var shortcut: String
	var credits: UInt8
	var level: Level
}

let courses = [
	Course(name: "Basics of Object Oriented Design", shortcut: "ZOO", credits: 5, level: .Bc),
	Course(name: "Development in iOS1", shortcut: "VI1", credits: 5, level: .Bc),
	Course(name: "Development in iOS2", shortcut: "VI2", credits: 5, level: .Bc),
	Course(name: "User Interface Design", shortcut: "NUR", credits: 6, level: .MSc)
]

var cancellable = Set<AnyCancellable>()
let coursesPublisher = courses.publisher

// vsechny zkratky s prefixem na zaklade typu programu
// E(B|N|D)C-...
var coursesShortcuts = Array<String>()

coursesPublisher
    .filter { $0.level == .Bc }
    .map { "EBC-\($0.shortcut)" }
//    .map { // taky OK
//        switch $0.level {
//        case .Bc: "EBC-\($0.shortcut)"
//        case .MSc: "ENC-\($0.shortcut)"
//        case .PhD: "EDC-\($0.shortcut)"
//        }
//    }
    .sink {
//        print($0)
        coursesShortcuts.append($0)
    }
    .store(in: &cancellable)

coursesPublisher
    .filter { $0.level == .MSc }
    .map { "ENC-\($0.shortcut)" }
    .sink {
//        print($0)
        coursesShortcuts.append($0)
    }
    .store(in: &cancellable)

print(coursesShortcuts)


