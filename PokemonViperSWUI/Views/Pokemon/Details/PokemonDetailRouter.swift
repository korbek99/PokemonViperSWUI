//
//  PokemonDetailRouter.swift
//  PokemonViperSWUI
//
//  Created by Jose Preatorian on 03-02-26.
//

import Foundation
import SwiftUI
import SwiftUI

class PokemonDetailRouter {

    static func createModule(with pokemon: PokemonResult) -> AnyView {

        let rawID = pokemon.url.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
                               .components(separatedBy: "/").last ?? "1"
        
        let interactor = PokemonDetailInteractor()
        let presenter = PokemonDetailPresenter(pokemonId: rawID)
        let service = PokemonDataService() 

        presenter.interactor = interactor
        interactor.pokemonService = service
        
        let view = PokemonDetailsView(pokemon: pokemon, presenter: presenter)
        
        return AnyView(view)
    }
    
    static func destinationDetail(for pokemon: PokemonResult) -> AnyView {
            return PokemonDetailRouter.createModule(with: pokemon)
        }
}
