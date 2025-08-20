//
//  FavoritesView.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-19.
//

import Foundation
import SwiftUI

struct FavoritesView: View{
    var body: some View {
        NavigationView {
            Text("You haven't saved any recipe for favorites yet")
                .padding()
                .navigationTitle("Favorites")
            
        }//embed navigation view (embed text..)
        .navigationViewStyle(.stack)
    }
}

struct FavoritesView_Previews: PreviewProvider {
    static var previews: some View{
        FavoritesView()
    }
}
