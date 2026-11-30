//
//  HelloRecipesApp.swift
//  HelloRecipes
//
//  Created by Mohammad Azam on 11/13/26.
//

import SwiftUI
import FoundationModels

@main
struct HelloRecipesApp: App {
    
    @State private var recipeRecommender = RecipeRecommender()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                IngredientListScreen() 
            }.environment(recipeRecommender)
        }
    }
}
