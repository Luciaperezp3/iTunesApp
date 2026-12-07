import SwiftUI

struct SongView: View {
    @Environment(SongViewModel.self) private var viewModel
    @State private var searchText = ""
    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {

                // 1. Estado inicial: todavía no se ha buscado
                case .idle:
                    ContentUnavailableView("Busca canciones",
                                           systemImage: "music.note",
                                           description: Text("Empieza a escribir para buscar..."))

                // 2. Cargando
                case .loading:
                    ProgressView("Buscando...")

                // 3. Con resultados o sin resultados
                case .loaded(let songs):
                    if songs.isEmpty {
                        ContentUnavailableView.search(text: searchText)
                    } else {
                        List(songs) { song in
                            VStack(alignment: .leading) {
                                Text(song.trackName).bold()
                                Text(song.artistName).foregroundStyle(.secondary)
                            }
                        }
                    }

                // 4. Error con botón de reintentar
                case .error(let message):
                    ContentUnavailableView {
                        Label("Algo ha fallado", systemImage: "wifi.exclamationmark")
                    } description: {
                        Text(message)
                    } actions: {
                        Button("Reintentar") { viewModel.retry() }
                    }
                }
            }
            .navigationTitle("Songs")
            .searchable(text: $searchText, prompt: "Busca una canción")
            .onSubmit(of: .search) {
                viewModel.search(searchText)
            }.onChange(of: searchText) { _, newValue in
                if newValue.isEmpty {
                    viewModel.search("")
                }
            }
        }
    }
}

#Preview {
    SongView().environment(SongViewModel())
}
