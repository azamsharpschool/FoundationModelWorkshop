//
//  IngredientListScreen.swift
//  HelloRecipes
//
//  Created by Mohammad Azam on 11/13/26.
//

import SwiftUI

struct IngredientListScreen: View {
    
    @State private var selectedIngredients: Set<Ingredient> = []
    @State private var isPresented: Bool = false
    
    @Environment(RecipeRecommender.self) private var recipeRecommender
    
    let ingredients = Ingredient.all()
    
    var body: some View {
        List(ingredients) { ingredient in
            HStack(spacing: 20) {
                Image(systemName: ingredient.image)
                Text(ingredient.name)
                Spacer()
                Image(systemName: selectedIngredients.contains(ingredient) ? "checkmark.square.fill": "square")
            }
            .contentShape(Rectangle())
            .onTapGesture {
              toggleIngredientSelection(ingredient)
            }
        }.navigationTitle("Ingredients")
            .overlay(alignment: .bottom) {
                
                if !selectedIngredients.isEmpty {
                    
                    Button(action: {
                        recipeRecommender.clearRecipes()
                        isPresented = true
                    }, label: {
                        Text("Suggest Recipes")
                    })
                    .disabled(recipeRecommender.isResponding)
                    .background(.clear)
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .padding()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .toolbar(content: {
                ToolbarItem(placement: .topBarTrailing) {
                    if !selectedIngredients.isEmpty {
                        Button("Clear") {
                            selectedIngredients = []
                        }
                    }
                }
            })
            .animation(.smooth, value: selectedIngredients.isEmpty)
            .sheet(isPresented: $isPresented) {
                NavigationStack {
                    RecipeListScreen(ingredients: selectedIngredients)
                }
            }
    }
    
    private func toggleIngredientSelection(_ ingredient: Ingredient) {
        if selectedIngredients.contains(ingredient) {
            selectedIngredients.remove(ingredient)
        } else {
            selectedIngredients.insert(ingredient)
        }
    }
}

#Preview(traits: .recipeRecommender) {
    NavigationStack {
        IngredientListScreen()
    }
}
