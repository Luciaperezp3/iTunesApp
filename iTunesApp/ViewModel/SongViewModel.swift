import Observation
import Foundation

@Observable
class SongViewModel {
    private(set) var state: APIState<Song> = .idle
    private var lastSearch = ""
    
    func search(_ text: String) {
        let trimmedText = text.trimmingCharacters(in: .whitespacesAndNewlines)

        guard trimmedText.isEmpty == false else {
            state = .idle
            return
        }
        lastSearch = trimmedText
        


        var components = URLComponents(string: "https://itunes.apple.com/search")
        components?.queryItems = [
            URLQueryItem(name: "term", value: trimmedText),
            URLQueryItem(name: "media", value: "music"),
            URLQueryItem(name: "entity", value: "song")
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
        search(lastSearch)
    }
}
