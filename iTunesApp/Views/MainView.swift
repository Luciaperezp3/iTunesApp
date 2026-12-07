import SwiftUI

struct MainView: View {
    @Environment(SongViewModel.self) private var songViewModel
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("HOLAAAAAA")
            

        }
        .task {
                    songViewModel.search("rosalía")                }
        .padding()
    }
}

#Preview {
    MainView().environment(SongViewModel()).environment(MusicVideoViewModel())
}
