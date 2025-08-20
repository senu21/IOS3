//
//  HomeView.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-19.
//

import Foundation
import SwiftUI

struct HomeView: View{
   @EnvironmentObject var recipesVM: RecipesViewModel
    
    var body: some View {
        NavigationView {
         
        ScrollView{
            RecipeList(recipes: recipesVM.recipes)
            }
            .navigationTitle("My Recipes")
        }

        .navigationViewStyle(.stack)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View{
        HomeView()
            .environmentObject(RecipesViewModel())
    }
}
