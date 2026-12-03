import SwiftUI

extension Recipe {
    @MainActor static let pizzaPasta: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Pizza Pasta"
        recipe.servings = 6
        recipe.prepTimeInMinutes = 10
        recipe.cookTimeInMinutes = 35
        recipe.tags = [.dinner, .mainDish]
        recipe.customTags = ["Pasta", "Casserole"]
        recipe.photo = UIImage(resource: .pizzaPasta).pngData()
        recipe.notes = "Pretty much any pizza topping works here, I like swapping the mushrooms for peppers or olives. Just make sure your dish is oven safe"
        
        let sauceSection = Section(belongsTo: recipe)
        sauceSection.name = "Sauce"
        sauceSection.ingredients = [
            .init(belongsTo: sauceSection, amount: "2", measurement: .tablespoon, name: "olive oil (optional)"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .pound, name: "Italian sausage"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .item, name: "onion (diced)"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .cup, name: "mushrooms (diced)"),
            .init(belongsTo: sauceSection, amount: "2", measurement: .can, name: "tomatoes (petite, diced)"),
            .init(belongsTo: sauceSection, amount: "2", measurement: .can, name: "tomato paste"),
            .init(belongsTo: sauceSection, amount: "4", measurement: .item, name: "garlic cloves (minced)"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .tablespoon, name: "Italian seasoning"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .tablespoon, name: "basil"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .tablespoon, name: "oregano")
        ]
        sauceSection.steps = [
            .init(belongsTo: sauceSection, text: "Get a large pan and heat on a medium setting, adding a little olive oil if your sausage is lean. Add the Italian sausage and onion and cook until the sausage is browned breaking it apart as it cooks, about 5-7 minutes"),
            .init(belongsTo: sauceSection, text: "Next, add the mushrooms and cook until softened, about 3-4 minutes. Then add the garlic and sauté for 1 minute"),
            .init(belongsTo: sauceSection, text: "After that add the tomatoes and tomato paste. Then add the Italian seasoning, basil, and oregano. Cover and let it simmer on low heat for 10 minutes")
        ]
        
        let pastaSection = Section(belongsTo: recipe)
        pastaSection.name = "Pasta"
        pastaSection.ingredients = [
            .init(belongsTo: pastaSection, amount: "1", measurement: .box, name: "penne pasta"),
            .init(belongsTo: pastaSection, amount: "1", measurement: .pinch, name: "salt")
        ]
        pastaSection.steps = [
            .init(belongsTo: pastaSection, text: "While the sauce is simmering go ahead and cook the penne and remember to add salt to the pot"),
            .init(belongsTo: pastaSection, text: "When the pasta becomes al dente strain it and mix it with the sauce")
        ]
        
        let servingSection = Section(belongsTo: recipe)
        servingSection.name = "Oven"
        servingSection.ingredients = [
            .init(belongsTo: servingSection, amount: "1", measurement: .packet, name: "mozzarella (shredded)"),
            .init(belongsTo: servingSection, amount: "1", measurement: .packet, name: "pepperoni"),
            .init(belongsTo: servingSection, amount: "1", measurement: .item, name: "pasta (from Pasta section)")
        ]
        servingSection.steps = [
            .init(belongsTo: servingSection, text: "Preheat oven to 375°F and get an oven safe dish"),
            .init(belongsTo: servingSection, text: "Add about half the pasta to the dish. Then put half of the mozzarella on top. Repeat with the rest of the pasta and mozzarella"),
            .init(belongsTo: servingSection, text: "Top the dish with pepperoni and bake in the oven until the cheese is melted and bubbly, about 15-20 minutes. For a browned top, broil for the last 2-3 minutes")
        ]
        
        return recipe
    }()
}
