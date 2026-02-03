//
//  PokemonPresenter.swift
//  PokemonViperSWUI
//
//  Created by Jose Preatorian on 03-02-26.
//
import SwiftUI

class PokemonPresenter: ObservableObject {
    @Published var pokemonList: [PokemonResult] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    var interactor: PokemonInteractorInputProtocol?
    var router: PokemonRouter? 

    @MainActor
    func fetchPokemons() async {
        isLoading = true
        do {
            if let results = try await interactor?.fetchPokemons() {
                self.pokemonList = results
            }
        } catch {
            self.errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
