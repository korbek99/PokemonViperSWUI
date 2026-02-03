//
//  HomeView.swift
//  PokemonViperSWUI
//
//  Created by Jose Preatorian on 02-02-26.
//

import SwiftUI
struct HomeView: View {
    // Estado para controlar el menú lateral que pide PokemonView
    @State private var showMenu = false
    
    var body: some View {
        TabView {
            // Llamamos al Router para que ensamble el módulo VIPER
            PokemonRouter.createModule(showMenu: $showMenu)
                .tabItem {
                    Label("Pokemon", systemImage: "circle.grid.2x2.fill")
                }

            // Aquí harías lo mismo con FavoritesRouter si tuviera VIPER
            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "star.fill")
                }
            
            InfoView()
                .tabItem {
                    Label("Info", systemImage: "info.circle.fill")
                }
        }
        .tint(.red) // Sugerencia: Rojo queda más "Pokedex" que negro
    }
}

#Preview {
    HomeView()
       // .modelContainer(for: Entrenador.self, inMemory: true)
}
