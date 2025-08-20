//
//  AddRecipeView.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-19.
//

import SwiftUI

struct AddRecipeView: View {
    @EnvironmentObject var recipesVM: RecipesViewModel

    @State private var name: String = ""
    @State private var selectedCategory: Category = .main
    @State private var description: String = ""
    @State private var ingredients: String = ""
    @State private var directions: String = ""
    @State private var navigateToRecipe = false

    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Name")) {
                    TextField("Recipe Name", text: $name)
                }

                Section(header: Text("Category")) {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(Category.allCases, id: \.self) { category in
                            Text(category.rawValue).tag(category)
                        }
                    }
                    .pickerStyle(.menu)
                }

                Section(header: Text("Description")) {
                    TextEditor(text: $description)
                        .frame(height: 100)
                }

                Section(header: Text("Ingredients")) {
                    TextEditor(text: $ingredients)
                        .frame(height: 100)
                }

                Section(header: Text("Directions")) {
                    TextEditor(text: $directions)
                        .frame(height: 150)
                }
            }

            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Label("Cancel", systemImage: "xmark")
                            .labelStyle(.iconOnly)
                    }
                }

                ToolbarItem {
                    NavigationLink(isActive: $navigateToRecipe) {
                        if let lastRecipe = recipesVM.recipes.last {
                            RecipeView(recipe: lastRecipe)
                                .navigationBarBackButtonHidden(true)
                        }
                    } label: {
                        Button {
                            saveRecipe()
                            navigateToRecipe = true
                        } label: {
                            Label("Done", systemImage: "checkmark")
                                .labelStyle(.iconOnly)
                        }
                    }
                    .disabled(name.isEmpty)
                }
            }

            .navigationTitle("New Recipe")
            .navigationBarTitleDisplayMode(.inline)
        }
        .navigationViewStyle(.stack)
    }
}

// MARK: - Preview
#Preview {
    AddRecipeView()
        .environmentObject(RecipesViewModel())
}

// MARK: - Save Logic
extension AddRecipeView {
    private func saveRecipe() {
        let recipe = Recipe(
            name: name,
            image: "", // Placeholder, you can later add image picking
            description: description,
            ingredients: ingredients,
            directions: directions,
            category: selectedCategory.rawValue,
            url: ""
        )

        recipesVM.addRecipe(recipe: recipe)
    }
}
