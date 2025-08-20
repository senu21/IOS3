import SwiftUI

@main
struct RecipeApp4App: App {
    @StateObject private var authVM = AuthViewModel()
    @StateObject private var recipesVM = RecipesViewModel()
    
    var body: some Scene {
        WindowGroup {
            if authVM.isLoggedIn {
                // Show main app after login
                ContentView()
                    .environmentObject(authVM)
                    .environmentObject(recipesVM)
            } else {
                // Show login/signup screen first
                LoginView()
                    .environmentObject(authVM)
            }
        }
    }
}
