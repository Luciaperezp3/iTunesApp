//
//  SongView.swift
//  iTunesApp
//
//  Created by user306183 on 11/23/26.
//

import SwiftUI

struct SongView: View {
    @Environment(SongViewModel.self) private var viewModel
    
    var body: some View {
        Text("Songs")
    }
}

#Preview {
    SongView().environment(SongViewModel())
}
