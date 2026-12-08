//
//  RecipeListScreen.swift
//  HelloRecipes
//
//  Created by Mohammad Azam on 11/13/26.
//

import SwiftUI
import FoundationModels

struct RecipeListScreen: View {
    
    let ingredients: Set<Ingredient>
    @Environment(RecipeRecommender.self) private var recipeRecommender
    @State private var errorMessage: String?
    @State private var hasLoadedRecipes = false
    
    var body: some View {
        List {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "carrot.fill")
                    .foregroundStyle(.green)
                    .font(.title3)

                VStack(alignment: .leading, spacing: 6) {
                    Text("Your Ingredients")
                        .font(.subheadline)
                        .fontWeight(.semibold)

                    Text(ingredients.map(\.name), format: .list(type: .and))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 0)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.green.opacity(0.08), in: RoundedRectangle(cornerRadius: 16))
            
            if let errorMessage {
                Text(errorMessage)
            } else if recipeRecommender.recipes.isEmpty {
               ProgressView("Loading delicious recipes...")
                    .frame(maxWidth: .infinity, alignment: .center)
            } else {
                ForEach(recipeRecommender.recipes) { recipe in
                    NavigationLink {
                        RecipeStepListScreen(recipeName: recipe.name ?? "Untitled Recipe")
                    } label: {
                        VStack(alignment: .leading) {
                            Text(recipe.name ?? "")
                            Text(recipe.description ?? "")
                                .opacity(0.5)
                        }
                    }.disabled(!hasLoadedRecipes)
                }
            }
        }.task {
            
            guard !hasLoadedRecipes else { return }
            
            do {
                try await recipeRecommender.suggestRecipes(for: ingredients)
                hasLoadedRecipes = true
            } catch {
                errorMessage = "Unable to load the recipes."
                print(error.localizedDescription)
            }
        }
    }
}

#Preview(traits: .recipeRecommender) {
    NavigationStack {
        RecipeListScreen(ingredients: [
            Ingredient(name: "Chicken", image: "fork.knife"),
            Ingredient(name: "Tomato", image: "carrot"),
            Ingredient(name: "Rice", image: "fork.knife")
        ])
    }
}
    
