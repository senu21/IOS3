import Foundation

class RecipesViewModel: ObservableObject {
    @Published private(set) var recipes: [Recipe] = []
    
    init() {
        recipes = Recipe.all   // keep this ONLY if you want sample data on launch
    }
    
    func addRecipe(recipe: Recipe) {
        recipes.append(recipe)
    }
}
