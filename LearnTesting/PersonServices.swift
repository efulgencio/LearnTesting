import Foundation

protocol PersonListService {
    func fetchPersons() async throws -> [Person]
}

protocol PersonNameService {
    func fetchName(for id: Int) async throws -> String
}

struct MockPersonListService: PersonListService {
    func fetchPersons() async throws -> [Person] {
        // Simulate latency
        try await Task.sleep(nanoseconds: 300_000_000)
        return [
            Person(id: 1, name: "Alice"),
            Person(id: 2, name: "Bob"),
            Person(id: 3, name: "Charlie"),
        ]
    }
}

struct MockPersonNameService: PersonNameService {
    func fetchName(for id: Int) async throws -> String {
        // Simulate latency
        try await Task.sleep(nanoseconds: 200_000_000)
        let names: [Int: String] = [
            1: "Alice",
            2: "Bob",
            3: "Charlie",
        ]
        return names[id] ?? "Unknown #\(id)"
    }
}
