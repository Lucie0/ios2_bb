import Foundation
import Combine

enum Department{
    case Informatics, Finance, Economics, Statistics
}

struct Teacher{
    var name: String
    var department: Department
    var sallary: Float
}

var cancellables = Set<AnyCancellable>()

let teachers = [
    Teacher(name: "David", department: .Informatics, sallary: 100235.5),
    Teacher(name: "Petr", department: .Finance, sallary: 56654.3),
    Teacher(name: "George", department: .Informatics, sallary: 54762.7),
    Teacher(name: "Jon", department: .Finance, sallary: 98765.2),
    Teacher(name: "John", department: .Economics, sallary: 43567.1),
    Teacher(name: "John", department: .Economics, sallary: 899.2)

]

let teachersPublisher = teachers.publisher

teachersPublisher
    .filter {
        // filter na informatiky
        // teacher in
        // teacher.department == .Informatics
        $0.department == .Informatics
    }
    .map {
        // vraci jmeno a plat
        "\($0.name) with salary \($0.sallary)"
    }
    .sink {
        // co delat, kdyz skonci
        print("Completed with \($0)")
    } receiveValue: { value in
        // co udelat se ziskanou hodnotou
        print("\(value)")
    }
    .store(in: &cancellables)

// samostatne pole, seznam platu
var salaries = Array<Float>()
teachersPublisher
    .map {
        // vraci plat
        $0.sallary
    }
    .sink {
        // co delat, kdyz skonci
        print("Completed with \($0)")
    } receiveValue: { value in
        // co udelat se ziskanou hodnotou
//        print("\(value)")
        salaries.append(value)
//        print(salaries)
    }
    .store(in: &cancellables)

