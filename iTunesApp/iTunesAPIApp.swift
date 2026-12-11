import SwiftUI

@main
struct iTunesAPIApp: App {
    
    @State private var songViewModel = SongViewModel()
    @State private var musicVideoViewModel = MusicVideoViewModel()
    @State private var settingsViewModel = SettingsViewModel() 
    
    var body: some Scene {
        WindowGroup {
            MainView()
                .environment(songViewModel)
                .environment(musicVideoViewModel)
                .environment(settingsViewModel)
        }
    }
}
