import SwiftUI

struct MusicVideoView: View {
    @Environment(MusicVideoViewModel.self) private var viewModel
    @Environment(SettingsViewModel.self) private var settingsViewModel
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            VStack {
                switch viewModel.state {

                // 1. Estado inicial
                case .idle:
                    Image(systemName: "play.rectangle")
                        .font(.largeTitle)
                        .foregroundStyle(.accent)
                    Text("Empieza a escribir para buscar...")
                        .foregroundStyle(.accent)

                // 2. Cargando
                case .loading:
                    ProgressView("Buscando...")

                // 3. Con resultados o sin resultados
                case .loaded(let videos):
                    if videos.isEmpty {
                        Image(systemName: "magnifyingglass")
                            .font(.largeTitle)
                            .foregroundStyle(.accentColorSecondary)
                        Text("No hay resultados para \"\(searchText)\"")
                            .foregroundStyle(.accentColorSecondary)
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(viewModel.sorted(videos)) { video in
                                    NavigationLink {
                                        MusicVideoDetailView(video: video)
                                    } label : {
                                        CardView(
                                            artworkURL: video.artworkUrl100,
                                            trackName: video.trackName,
                                            artistName: video.artistName,
                                            secondaryText: video.formattedDuration,
                                            primaryGenreName: video.primaryGenreName,
                                            releaseDate: video.releaseDate,
                                            fallBackIcon: "play.rectangle"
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
            .navigationTitle("Music Videos")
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
            .searchable(text: $searchText, prompt: "Busca un videoclip")
            .onSubmit(of: .search) {
                viewModel.search(searchText, country: settingsViewModel.country)
            }
            .onChange(of: searchText) { _, newValue in
                if newValue.isEmpty {
                    viewModel.search("" , country: settingsViewModel.country)
                }
            }
        }
    }
}

#Preview {
    MusicVideoView()
        .environment(MusicVideoViewModel())
        .environment(SettingsViewModel())
}
