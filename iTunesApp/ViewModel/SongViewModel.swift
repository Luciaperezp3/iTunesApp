import Observation
import Foundation

@Observable
class SongViewModel {
    private(set) var state: APIState<Song> = .idle
    private var lastSearch = ""
    private(set) var sortOption: SortOption = .relevance
    private var lastCountry: Country = .spain
    
    func search(_ text: String, country: Country) {
        let trimmedText = text.trimmingCharacters(in: .whitespacesAndNewlines)

        guard trimmedText.isEmpty == false else {
            state = .idle
            return
        }
        lastSearch = trimmedText
        lastCountry = country


        var components = URLComponents(string: "https://itunes.apple.com/search")
        components?.queryItems = [
            URLQueryItem(name: "term", value: trimmedText),
            URLQueryItem(name: "media", value: "music"),
            URLQueryItem(name: "entity", value: "song"),
            URLQueryItem(name: "country", value: country.rawValue)
        ]
        guard let urlString = components?.url?.absoluteString else {
            state = .error("URL no válida")
            return
        }

        state = .loading
        Task {
            do {
                let songs: [Song] = try await APIService.fetchData(stringURL: urlString)
                state = .loaded(songs)
            } catch {
                state = .error(error.localizedDescription)
            }
        }
    }

    func retry() {
        search(lastSearch, country: lastCountry)
    }
    
    // EXTRA: Ordenación

    func changeSortOption(to option: SortOption) {
        sortOption = option
    }

    func sorted(_ songs: [Song]) -> [Song] {
        switch sortOption {
        case .relevance:
            return songs
        case .date:
            return songs.sorted { first, second in
                (first.releaseDate ?? "") > (second.releaseDate ?? "")
            }
        case .duration:
            return songs.sorted { first, second in
                (first.trackTimeMillis ?? Int.max) < (second.trackTimeMillis ?? Int.max)
            }
        case .price:
            return songs.sorted { first, second in
                (first.trackPrice ?? Double.greatestFiniteMagnitude) < (second.trackPrice ?? Double.greatestFiniteMagnitude)
            }
        }
    }
}
