import Observation
import Foundation

@Observable
class MusicVideoViewModel {
    private(set) var state: APIState<MusicVideo> = .idle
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
            URLQueryItem(name: "media", value: "musicVideo"),
            URLQueryItem(name: "entity", value: "musicVideo"),
            URLQueryItem(name: "country", value: country.rawValue)
        ]
        guard let urlString = components?.url?.absoluteString else {
            state = .error("URL no válida")
            return
        }

        state = .loading
        Task {
            do {
                let videos: [MusicVideo] = try await APIService.fetchData(stringURL: urlString)
                state = .loaded(videos)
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

        func sorted(_ videos: [MusicVideo]) -> [MusicVideo] {
            switch sortOption {
            case .relevance:
                return videos
            case .date:
                return videos.sorted { first, second in
                    (first.releaseDate ?? "") > (second.releaseDate ?? "")
                }
            case .duration:
                return videos.sorted { first, second in
                    (first.trackTimeMillis ?? Int.max) < (second.trackTimeMillis ?? Int.max)
                }
            case .price:
                return videos.sorted { first, second in
                    (first.trackPrice ?? Double.greatestFiniteMagnitude) < (second.trackPrice ?? Double.greatestFiniteMagnitude)
                }
            }
        }
}
