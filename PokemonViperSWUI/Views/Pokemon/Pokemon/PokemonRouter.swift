//
//  PokemonRouter.swift
//  PokemonViperSWUI
//
//  Created by Jose Preatorian on 03-02-26.
//
import SwiftUI

protocol PokemonRouterProtocol {
    static func createModule(showMenu: Binding<Bool>) -> AnyView
   
}

class PokemonRouter: PokemonRouterProtocol {
 
    static func createModule(showMenu: Binding<Bool>) -> AnyView {
       
        let interactor = PokemonInteractor()
        let presenter = PokemonPresenter()
        let service = PokemonService()

        presenter.interactor = interactor
        interactor.pokemonService = service

        let view = PokemonView(presenter: presenter, showMenu: showMenu)
        
        return AnyView(view)
    }

}
