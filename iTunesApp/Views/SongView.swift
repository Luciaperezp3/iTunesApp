import SwiftUI

struct SongView: View {
    @Environment(SongViewModel.self) private var viewModel
    @Environment(SettingsViewModel.self) private var settingsViewModel
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            VStack {
                switch viewModel.state {

                // 1. Estado inicial
                case .idle:
                    Image(systemName: "music.note")
                        .font(.largeTitle)
                        .foregroundStyle(.accent)
                    Text("Empieza a escribir para buscar...")
                        .foregroundStyle(.accent)

                // 2. Cargando
                case .loading:
                    ProgressView("Buscando...")

                // 3. Con resultados o sin resultados
                case .loaded(let songs):
                    if songs.isEmpty {
                        Image(systemName: "magnifyingglass")
                            .font(.largeTitle)
                            .foregroundStyle(.accentColorSecondary)
                        Text("No hay resultados para \"\(searchText)\"")
                            .foregroundStyle(.accentColorSecondary)
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(viewModel.sorted(songs)) { song in
                                    NavigationLink {
                                        SongDetailView(song: song)
                                    } label : {
                                        CardView(
                                            artworkURL: song.artworkUrl100,
                                            trackName: song.trackName,
                                            artistName: song.artistName,
                                            secondaryText: song.collectionName ?? "Álbum desconocido",
                                            primaryGenreName: song.primaryGenreName,
                                            releaseDate: song.releaseDate,
                                            fallBackIcon: "music.note"
                                        )
                                    }.buttonStyle(.plain)
                                }
                            }
                        }.padding(.horizontal, 16)
                            .padding(.vertical, 12)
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
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle("Songs")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        ForEach(SortOption.allCases, id: \.self) { option in
                            Button {
                                viewModel.changeSortOption(to: option)
                            } label: {
                                if viewModel.sortOption == option {
                                    Label(option.rawValue, systemImage: "checkmark")
                                } else {
                                    Text(option.rawValue)
                                }
                            }
                        }
                    } label: {
                        Label("Ordenar", systemImage: "arrow.up.arrow.down")
                    }
                }
            }
            .searchable(text: $searchText, prompt: "Busca una canción")
            .onSubmit(of: .search) {
                viewModel.search(searchText , country: settingsViewModel.country)
            }
            .onChange(of: searchText) { _, newValue in
                if newValue.isEmpty {
                    viewModel.search("", country: settingsViewModel.country)
                }
            }
        }
    }
}

#Preview {
    SongView()
        .environment(SongViewModel())
        .environment(SettingsViewModel())
}
