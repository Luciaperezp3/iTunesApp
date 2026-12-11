import Observation
import Foundation

@Observable
class SettingsViewModel {
    private(set) var country: Country = .spain

    func changeCountry(to newCountry: Country) {
        country = newCountry
    }
}
