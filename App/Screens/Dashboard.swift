import SwiftData
import SwiftUI

struct Dashboard: View {
    @Query(sort: \Recipe.createdDate, order: .reverse) private var recipes: [Recipe]

    @State private var newRecipe: NewRecipe?
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            RecipeList(recipes: recipes, searchText: searchText)
                .navigationTitle("Recipes")
                .searchable(text: $searchText, prompt: "Recipes, ingredients, tags")
                .toolbar {
                    Button("New Recipe", systemImage: "square.and.pencil") {
                        newRecipe = NewRecipe(recipe: Recipe())
                    }
                }
                .fullScreenCover(item: $newRecipe) { item in
                    AddRecipe(recipe: item.recipe)
                }
                .navigationDestination(for: Recipe.self) { recipe in
                    EditRecipe(recipe: recipe)
                }
        }
    }
}

private struct NewRecipe: Identifiable {
    let recipe: Recipe
    var id: Recipe.ID { recipe.id }
}

/// Edits a recipe that hasn't been saved yet. It's inserted when this appears, so Cancel's rollback
/// throws it away again.
private struct AddRecipe: View {
    @Environment(\.modelContext) private var modelContext
    
    @Bindable var recipe: Recipe
    
    @State private var isFirstAppear = true
    
    var body: some View {
        NavigationStack {
            EditRecipe(recipe: recipe)
        }
        .onAppear {
            if isFirstAppear {
                isFirstAppear = false
                modelContext.insert(recipe)
            }
        }
    }
}

#Preview {
    let container = ModelContainer.previewContainer
    
    return NavigationStack {
        Dashboard()
    }
    .modelContainer(container)
}
