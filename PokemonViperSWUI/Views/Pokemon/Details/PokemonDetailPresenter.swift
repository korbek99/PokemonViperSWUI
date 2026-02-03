//
//  PokemonDetailPresenter.swift
//  PokemonViperSWUI
//
//  Created by Jose Preatorian on 03-02-26.
//

import Foundation
import SwiftUI

class PokemonDetailPresenter: ObservableObject {
    @Published var pokemon: PokemonDetails?
    @Published var isLoading = false
    @Published var errorMessage: String?

    var interactor: PokemonDetailInteractorInputProtocol?
    var pokemonId: String

    init(pokemonId: String) {
        self.pokemonId = pokemonId
    }

    @MainActor
    func getDetails() async {
        isLoading = true
        errorMessage = nil
        
        do {
            if let results = try await interactor?.fetchPokemonDetails(id: pokemonId) {
                self.pokemon = results.first
            }
        } catch {
            self.errorMessage = error.localizedDescription
            print("❌ Error en Presenter: \(error)")
        }
        
        isLoading = false
    }
}
