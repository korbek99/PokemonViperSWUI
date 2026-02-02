//
//  HomeView.swift
//  PokemonViperSWUI
//
//  Created by Jose Preatorian on 02-02-26.
//

import SwiftUI

struct HomeView: View {
    
    var body: some View {
        TabView {

            PokemonView()
                .tabItem {
                    Label("Pokemon", systemImage: "circle.grid.2x2.fill")
                }

            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "star.fill")
                }
            
            InfoView()
                .tabItem {
                    Label("Info", systemImage: "info.circle.fill")
                }
        }
        .tint(.black)
    }
}

#Preview {
    HomeView()
       // .modelContainer(for: Entrenador.self, inMemory: true)
}
