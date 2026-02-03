//
//  PokemonInteractor.swift
//  PokemonViperSWUI
//
//  Created by Jose Preatorian on 03-02-26.
//

import Foundation
protocol PokemonInteractorInputProtocol {
    func fetchPokemons() async throws -> [PokemonResult]
}

class PokemonInteractor: PokemonInteractorInputProtocol {
    var pokemonService: PokemonServiceProtocol?

    func fetchPokemons() async throws -> [PokemonResult] {
       
        guard let service = pokemonService as? PokemonService else { return [] }
        return try await service.getArticles()
    }
}
