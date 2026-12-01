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
    
    var body: some View {
        List(1...10, id: \.self) { step in
            VStack(alignment: .leading) {
                
                HStack {
                    
                        Text("\(step)")
                            .padding(8)
                            .background(.green)
                            .foregroundStyle(.white)
                            .clipShape(Circle())
                    
                    Text("Step #\(step)")
                        .font(.headline)
                }
                Text("Step Instructions: \(step)")
            }
        }
        .navigationTitle(recipeName)
        .task {
            
            // createRecipeSteps
            
        }
    }
}

#Preview {
    NavigationStack {
        RecipeStepListScreen(
            recipeName: "Garlic Butter Chicken"
        )
    }
}
