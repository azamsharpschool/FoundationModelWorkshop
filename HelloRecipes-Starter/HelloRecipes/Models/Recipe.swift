//
//  Recipe.swift
//  HelloRecipes
//
//  Created by Mohammad Azam on 11/13/26.
//

import Foundation
import FoundationModels

@Generable()
struct Recipe: Identifiable {
    
    var id: String { name }
    
    let name: String
    let description: String
}

@Generable()
struct RecipeStep: Identifiable {
    let stepNumber: Int
    let name: String
    let instructions: String
    
    var id: Int {
        stepNumber
    }
}
