//
//  NewRecipeView.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-19.
//
import SwiftUI

struct NewRecipeView: View{
    @State private var showAddRecipe = false
    var body: some View {
        NavigationView {
            Button("Add recipe manually")
            {
                showAddRecipe = true
            }
                .navigationTitle("New Recipe")
                .sheet(isPresented: $showAddRecipe){
                    AddRecipeView()
                }
            
        }//embed navigation view (embed text..)
        .navigationViewStyle(.stack)
    }
}

struct NewRecipeView_Previews: PreviewProvider {
    static var previews: some View{
        NewRecipeView()
    }
}
