import SwiftUI

struct SongView: View {
    @Environment(SongViewModel.self) private var viewModel
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            VStack {
                switch viewModel.state {

                // 1. Estado inicial
                case .idle:
                    Image(systemName: "music.note")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                    Text("Empieza a escribir para buscar...")
                        .foregroundStyle(.secondary)

                // 2. Cargando
                case .loading:
                    ProgressView("Buscando...")

                // 3. Con resultados o sin resultados
                case .loaded(let songs):
                    if songs.isEmpty {
                        Image(systemName: "magnifyingglass")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        Text("No hay resultados para \"\(searchText)\"")
                            .foregroundStyle(.secondary)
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
                    Image(systemName: "wifi.exclamationmark")
                        .font(.largeTitle)
                        .foregroundStyle(.red)
                    Text(message)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                    Button("Reintentar") {
                        viewModel.retry()
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
            .padding()
            .navigationTitle("Songs")
            .searchable(text: $searchText, prompt: "Busca una canción")
            .onSubmit(of: .search) {
                viewModel.search(searchText)
            }
            .onChange(of: searchText) { _, newValue in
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
