//
//  SettingsView.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-19.
//

import Foundation
import SwiftUI

struct SettingsView: View{
    var body: some View {
        NavigationView {
            Text("v1.0.0")
                .navigationTitle("Settings")
            
        }//embed navigation view (embed text..)
        .navigationViewStyle(.stack)
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View{
        SettingsView()
    }
}
