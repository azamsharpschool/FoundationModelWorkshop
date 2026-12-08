//
//  RecipeStepListScreen.swift
//  HelloRecipes
//
//  Created by Mohammad Azam on 11/14/26.
//

import SwiftUI
import FoundationModels

struct RecipeStepListScreen: View {
    
    let recipeName: String
    @Environment(RecipeRecommender.self) private var recipeRecommender
    @State private var recipeSteps: [RecipeStep.PartiallyGenerated] = []
    
    var body: some View {
        List(recipeSteps) { step in
            VStack(alignment: .leading) {
                
                HStack {
                    if let stepNumber = step.stepNumber {
                        Text("\(stepNumber)")
                            .padding(8)
                            .background(.green)
                            .foregroundStyle(.white)
                            .clipShape(Circle())
                    }
                    Text(step.name ?? "")
                        .font(.headline)
                }
                Text(step.instructions ?? "")
            }
        }
        .navigationTitle(recipeName)
        .task {
            do {
                let stream = recipeRecommender.createRecipeSteps(recipeName)
                for try await partialResponse in stream {
                    recipeSteps = partialResponse.content
                }
            } catch {
                print(error.localizedDescription)
            }
        }
    }
}

#Preview(traits: .recipeRecommender) {
    NavigationStack {
        RecipeStepListScreen(
            recipeName: "Garlic Butter Chicken"
        )
    }
}
