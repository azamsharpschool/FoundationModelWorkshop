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
   
    var body: some View {
       Text("Recipe Steps Screen")
    }
}

#Preview {
    NavigationStack {
        RecipeStepListScreen(
            recipeName: "Garlic Butter Chicken"
        )
    }
}
