import SwiftUI

extension Recipe {
    @MainActor static let calabrianPasta: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Calabrian Pasta"
        recipe.servings = 6
        recipe.prepTimeInMinutes = 10
        recipe.cookTimeInMinutes = 25
        recipe.tags = [.dinner, .mainDish]
        recipe.customTags = ["Pasta", "Seafood"]
        recipe.photo = UIImage(resource: .calabrianPasta).pngData()
        recipe.notes = "If you can't find Calabrian chili paste, red pepper flakes will work in a pinch but you'll lose some of that smoky kick. You can also go all beef or all shrimp if that's what you have on hand"
        
        
        let pastaSection = Section(belongsTo: recipe)
        pastaSection.name = "Pasta"
        pastaSection.ingredients = [
            .init(belongsTo: pastaSection, amount: "1", measurement: .box, name: "bucatini pasta"),
            .init(belongsTo: pastaSection, amount: "1", measurement: .tablespoon, name: "salt")
        ]
        pastaSection.steps = [
            .init(belongsTo: pastaSection, text: "Get a pot and add the bucatini, salt, and some water. Bring to a boil and cook until al dente. You can start the sauce while this is happening"),
            .init(belongsTo: pastaSection, text: "When the pasta becomes al dente strain it, keeping a cup of the pasta water for the sauce")
        ]
        
        let sauceSection = Section(belongsTo: recipe)
        sauceSection.name = "Sauce"
        sauceSection.ingredients = [
            .init(belongsTo: sauceSection, amount: "8", measurement: .ounce, name: "beef (steak or beef bits)"),
            .init(belongsTo: sauceSection, amount: "8", measurement: .ounce, name: "shrimp (peeled)"),
            .init(belongsTo: sauceSection, amount: "1/4", measurement: .cup, name: "white wine (dry)"),
            .init(belongsTo: sauceSection, amount: "4", measurement: .item, name: "garlic cloves (minced)"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .teaspoon, name: "lemon juice"),
            .init(belongsTo: sauceSection, amount: "2", measurement: .tablespoon, name: "olive oil"),
            .init(belongsTo: sauceSection, amount: "3", measurement: .tablespoon, name: "butter"),
            .init(belongsTo: sauceSection, amount: "1/4", measurement: .cup, name: "tomato paste"),
            .init(belongsTo: sauceSection, amount: "1/3", measurement: .cup, name: "heavy cream"),
            .init(belongsTo: sauceSection, amount: "3", measurement: .tablespoon, name: "Calabrian chili paste"),
            .init(belongsTo: sauceSection, amount: "1/2", measurement: .cup, name: "Parmesan (grated)"),
            .init(belongsTo: sauceSection, amount: "1/2", measurement: .cup, name: "basil"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .cup, name: "pasta water (from Pasta section)"),
            .init(belongsTo: sauceSection, amount: "1", measurement: .item, name: "bucatini (from Pasta section)")
        ]
        sauceSection.steps = [
            .init(belongsTo: sauceSection, text: "Get a large saucepan, add olive oil, and heat on a medium setting. Sear the beef until browned, about 3-4 minutes. Pour in the white wine and scrape up the browned bits from the bottom, letting it cook down for 1-2 minutes"),
            .init(belongsTo: sauceSection, text: "Add butter, garlic, and shrimp and cook until the shrimp is pink and opaque, about 2-3 minutes"),
            .init(belongsTo: sauceSection, text: "Add Calabrian chili paste, lemon juice, heavy cream, pasta water, and tomato paste. Bring to a boil, reduce heat and let it simmer for 5 minutes"),
            .init(belongsTo: sauceSection, text: "Add the Parmesan and wait for it to melt then add the basil"),
            .init(belongsTo: sauceSection, text: "Add the bucatini and stir to coat. Serve topping with a little more Parmesan")
        ]
        
        return recipe
    }()
}
