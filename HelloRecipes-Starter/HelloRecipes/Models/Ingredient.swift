//
//  Ingredient.swift
//  HelloRecipes
//
//  Created by Mohammad Azam on 11/13/26.
//

import Foundation

struct Ingredient: Identifiable, Hashable {
    var id: String { name }
    let name: String
    let image: String

    static func all() -> Set<Ingredient> {
        [
            Ingredient(name: "Tomato", image: "carrot"),
            Ingredient(name: "Potato", image: "circle.fill"),
            Ingredient(name: "Onion", image: "circle.fill"),
            Ingredient(name: "Carrot", image: "carrot"),
            Ingredient(name: "Broccoli", image: "leaf.fill"),
            Ingredient(name: "Spinach", image: "leaf.fill"),
            Ingredient(name: "Mushroom", image: "circle.fill"),
            Ingredient(name: "Bell Pepper", image: "carrot"),
            Ingredient(name: "Garlic", image: "leaf"),
            Ingredient(name: "Cucumber", image: "carrot"),
            Ingredient(name: "Chicken", image: "fork.knife"),
            Ingredient(name: "Beef", image: "fork.knife"),
            Ingredient(name: "Salmon", image: "fish.fill"),
            Ingredient(name: "Eggs", image: "oval.fill"),
            Ingredient(name: "Milk", image: "cup.and.saucer.fill"),
            Ingredient(name: "Cheese", image: "square.fill"),
            Ingredient(name: "Rice", image: "fork.knife"),
            Ingredient(name: "Pasta", image: "fork.knife"),
            Ingredient(name: "Bread", image: "birthday.cake"),
            Ingredient(name: "Apple", image: "apple.logo")
        ]
    }
}

