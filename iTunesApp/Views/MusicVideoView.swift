import SwiftUI

struct MusicVideoView: View {
    @Environment(MusicVideoViewModel.self) private var viewModel
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {

                // 1. Estado inicial
                case .idle:
                    ContentUnavailableView("Busca videoclips",
                                           systemImage: "play.rectangle",
                                           description: Text("Empieza a escribir para buscar..."))

                // 2. Cargando
                case .loading:
                    ProgressView("Buscando...")

                // 3. Con resultados o sin resultados
                case .loaded(let videos):
                    if videos.isEmpty {
                        ContentUnavailableView.search(text: searchText)
                    } else {
                        List(videos) { video in
                            VStack(alignment: .leading) {
                                Text(video.trackName).bold()
                                Text(video.artistName).foregroundStyle(.secondary)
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
            .navigationTitle("Music Videos")
            .searchable(text: $searchText, prompt: "Busca un videoclip")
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
    MusicVideoView().environment(MusicVideoViewModel())
}
