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
    
    @State private var recipeRecommender: RecipeRecommender
    let model = SystemLanguageModel.default
    
    init() {
        let session = LanguageModelSession() {
                           """
                           You are an experienced chef.
                           Suggest recipes based on the ingredients provided
                           by the user.
                           
                           You may use common pantry staples.
                           Keep recipes simple and practical.
                           """
        }
        
        _recipeRecommender = State(initialValue: RecipeRecommender(session: session))
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                switch model.availability {
                    case .available:
                        let _ = print("AVAILABLE")
                        IngredientListScreen()
                    case .unavailable(.deviceNotEligible):
                        Text("This device does not support Apple Intelligence.")
                    case .unavailable(.appleIntelligenceNotEnabled):
                        Text("Apple Intelligence is not enabled.")
                    case .unavailable(.modelNotReady):
                        Text("The model is not ready. It may still be downloading.")
                    case .unavailable:
                        Text("The model is unavailable.")
                }
                
            }.environment(recipeRecommender)
        }
    }
}
