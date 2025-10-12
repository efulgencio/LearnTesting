import Foundation
import Observation

@MainActor
@Observable
final class PersonViewModel {
    // Inputs
    @ObservationIgnored private let listService: PersonListService
    @ObservationIgnored private let nameService: PersonNameService

    // Outputs / State
    var persons: [Person] = []
    var isLoading: Bool = false
    var selectedName: String? = nil

    init(listService: PersonListService, nameService: PersonNameService) {
        self.listService = listService
        self.nameService = nameService
    }

    func loadPersons() async {
        isLoading = true
        defer { isLoading = false }
        do {
            persons = try await listService.fetchPersons()
        } catch {
            // Handle error; for now, keep persons empty
            persons = []
        }
    }

    func loadName(for id: Int) async {
        isLoading = true
        defer { isLoading = false }
        do {
            selectedName = try await nameService.fetchName(for: id)
        } catch {
            selectedName = nil
        }
    }
}
