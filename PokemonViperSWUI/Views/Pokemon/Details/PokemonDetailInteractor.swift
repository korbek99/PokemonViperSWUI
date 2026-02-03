//
//  PokemonDetailInteractor.swift
//  PokemonViperSWUI
//
//  Created by Jose Preatorian on 03-02-26.
//

import Foundation
import Foundation

protocol PokemonDetailInteractorInputProtocol {
    func fetchPokemonDetails(id: String) async throws -> [PokemonDetails]
}

class PokemonDetailInteractor: PokemonDetailInteractorInputProtocol {
    var pokemonService: PokemonServiceDataProtocol?

    func fetchPokemonDetails(id: String) async throws -> [PokemonDetails] {
        guard let service = pokemonService as? PokemonDataService else { return [] }
        return try await service.getArticles(pokemonId: id)
    }
}
