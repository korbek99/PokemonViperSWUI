//
//  PokemonView.swift
//  PokemonViperSWUI
//
//  Created by Jose Preatorian on 02-02-26.
//

import SwiftUI

struct PokemonView: View {
    @StateObject var presenter: PokemonPresenter
    @State private var searchText = ""
    @Binding var showMenu: Bool
    
    private let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]

    var filteredPokemon: [PokemonResult] {
        searchText.isEmpty ? presenter.pokemonList : presenter.pokemonList.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.white.opacity(0.9).ignoresSafeArea()
                
                if presenter.isLoading {
                    ProgressView().tint(.red).scaleEffect(1.5)
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 15) {
                            ForEach(filteredPokemon, id: \.name) { pokemon in

                                NavigationLink(destination: PokemonDetailRouter.destinationDetail(for: pokemon)) {
                                    PokemonGridItem(pokemon: pokemon)
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Buscar Pokémon...")
            .task {
                await presenter.fetchPokemons()
            }
            
        }
    }
}

// MARK: - Grid Item
struct PokemonGridItem: View {
    let pokemon: PokemonResult
    
    private var rawID: String {
        pokemon.url.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
                   .components(separatedBy: "/").last ?? "1"
    }

    private var formattedID: String {
        if let idInt = Int(rawID) {
            return String(format: "%03d", idInt)
        }
        return rawID
    }
    
    var body: some View {

        VStack(spacing: 5) {
            HStack {
                Spacer()
                Text("#\(formattedID)")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.gray.opacity(0.6))
                    .padding(.trailing, 8)
                    .padding(.top, 6)
            }
            
            ZStack {
                Circle()
                    .fill(Color.gray.opacity(0.1))
                    .frame(height: 65)
                
                AsyncImage(url: AppConfig.pokemonImageUrl(for: rawID)) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable().scaledToFit().frame(width: 60, height: 60)
                    case .failure(_):
                        Image(systemName: "bolt.horizontal.circle.fill")
                            .foregroundColor(.gray.opacity(0.3))
                    case .empty:
                        ProgressView().controlSize(.small)
                    @unknown default:
                        EmptyView()
                    }
                }
                .id(rawID)
            }

            Text(pokemon.name.capitalized)
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(.primary)
                .lineLimit(1)
                .padding(.bottom, 8)
        }
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
    }
}

#Preview {
    
    let presenter = PokemonPresenter()
    let interactor = PokemonInteractor()
    let mockService = PokemonService()
    presenter.interactor = interactor
    interactor.pokemonService = mockService

    presenter.pokemonList = [
        PokemonResult(name: "Bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/"),
        PokemonResult(name: "Charmander", url: "https://pokeapi.co/api/v2/pokemon/4/"),
        PokemonResult(name: "Squirtle", url: "https://pokeapi.co/api/v2/pokemon/7/")
    ]
    
    return PokemonView(presenter: presenter, showMenu: .constant(false))
}

