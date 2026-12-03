import SwiftUI

extension Recipe {
    @MainActor static let palaminoSauce: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Palamino Sauce"
        recipe.servings = 4
        recipe.prepTimeInMinutes = 5
        recipe.cookTimeInMinutes = 30
        recipe.tags = [.dinner, .mainDish]
        recipe.customTags = ["Pasta"]
        recipe.photo = UIImage(resource: .palaminoSauce).pngData()
        recipe.notes = "Any short pasta works if you don't have rigatoni. Tossing a little sauce with the pasta right after straining keeps it from sticking together"
        
        let sauceSection = Section(belongsTo: recipe)
        sauceSection.name = "Sauce"
        sauceSection.ingredients = [
            .init(belongsTo: sauceSection, amount: "2", measurement: .tablespoon, name: "olive oil"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .pound, name: "Italian sausage"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .item, name: "onion (diced)"),
            .init(belongsTo: sauceSection, amount: "3", measurement: .item, name: "garlic cloves (minced)"),
            .init(belongsTo: sauceSection, amount: "14 1/2", measurement: .ounce, name: "tomatoes (diced)"),
            .init(belongsTo: sauceSection, amount: "18", measurement: .ounce, name: "marinara"),
            .init(belongsTo: sauceSection, amount: "1/2", measurement: .cup, name: "whipping cream")
        ]
        sauceSection.steps = [
            .init(belongsTo: sauceSection, text: "Heat olive oil in a large saucepan on a medium heat and add the Italian sausage. Cook until browned breaking it apart as it cooks, about 5-7 minutes. Drain most of the grease"),
            .init(belongsTo: sauceSection, text: "Add the onion and fry until softened, about 5 minutes"),
            .init(belongsTo: sauceSection, text: "Add the garlic and sauté for 1-2 minutes"),
            .init(belongsTo: sauceSection, text: "Stir in the marinara, diced tomatoes, and whipping cream. Bring to a boil then reduce heat and simmer for 15 minutes")
        ]
        
        let pastaSection = Section(belongsTo: recipe)
        pastaSection.name = "Pasta"
        pastaSection.ingredients = [
            .init(belongsTo: pastaSection, amount: "16", measurement: .ounce, name: "rigatoni pasta"),
            .init(belongsTo: pastaSection, amount: "1", measurement: .pinch, name: "salt")
        ]
        pastaSection.steps = [
            .init(belongsTo: pastaSection, text: "While the sauce is simmering go ahead and cook the rigatoni and remember to add salt to the pot"),
            .init(belongsTo: pastaSection, text: "When the pasta becomes al dente strain it and add some sauce to keep it from drying out")
        ]
        
        let servingSection = Section(belongsTo: recipe)
        servingSection.name = "Serving"
        servingSection.ingredients = [
            .init(belongsTo: servingSection, amount: "1", measurement: .cup, name: "Parmesan (grated or shaved)"),
            .init(belongsTo: servingSection, amount: "1/2", measurement: .cup, name: "parsley"),
            .init(belongsTo: servingSection, amount: "1", measurement: .item, name: "sauce (from Sauce section)"),
            .init(belongsTo: servingSection, amount: "1", measurement: .item, name: "rigatoni (from Pasta section)")
        ]
        servingSection.steps = [
            .init(belongsTo: servingSection, text: "Whisk half the Parmesan into the sauce until melted"),
            .init(belongsTo: servingSection, text: "Serve the sauce over the rigatoni and garnish with parsley and more Parmesan")
        ]
        
        return recipe
    }()
}
