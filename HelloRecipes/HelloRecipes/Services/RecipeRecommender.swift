//
//  RecipeRecommender.swift
//  HelloRecipes
//
//  Created by Mohammad Azam on 11/13/26.
//

import Foundation
import FoundationModels
import Observation

@Observable
class RecipeRecommender {
    
    let session: LanguageModelSession
    
    private(set) var recipes: [Recipe.PartiallyGenerated] = []
    
    init(session: LanguageModelSession) {
        self.session = session
    }
    
    func clearRecipes() {
        recipes = [] 
    }
    
    var isResponding: Bool {
        session.isResponding
    }
    
    func createRecipeSteps(_ recipeName: String) -> LanguageModelSession.ResponseStream<[RecipeStep]> {
        
        let prompt = "Create all the required steps for creating a recipe: \(recipeName)"
        let stream = session.streamResponse(to: prompt, generating: [RecipeStep].self)
        return stream
    }
    
    func suggestRecipes(for ingredients: Set<Ingredient>) async throws {
        
        let prompt = """
            Suggest 5 - 8 recipes based on the following ingredients: 
            \(ingredients.map { $0.name }.sorted().joined(separator: ", "))
            """
        
        let stream = session.streamResponse(to: prompt, generating: [Recipe].self)
        
        for try await partialResponse in stream {
            recipes = partialResponse.content
        }
    }
}
