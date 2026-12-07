//
//  MusicVideoView.swift
//  iTunesApp
//
//  Created by user306183 on 11/23/26.
//
//@Environment(RoomStore.self) private var ls

import SwiftUI



struct MusicVideoView: View {
    @Environment(MusicVideoViewModel.self) private var viewModel
    
    var body: some View {
        Text("Music Videos")
    }
}

#Preview {
    MusicVideoView().environment(MusicVideoViewModel())
}
