import SwiftUI

extension Recipe {
    @MainActor static let onePanPasta: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Meghan Markle's One-Pan Pasta"
        recipe.servings = 4
        recipe.prepTimeInMinutes = 5
        recipe.cookTimeInMinutes = 20
        recipe.tags = [.dinner, .mainDish, .vegetarian]
        recipe.customTags = ["Pasta", "One Pot"]
        recipe.photo = UIImage(resource: .onePanPasta).pngData()
        recipe.notes = "Toss in some shrimp or shredded chicken if you want to make it heartier. If you're using a thicker green like Swiss chard, chop it small so it wilts in time"

        let section = Section(belongsTo: recipe)
        section.name = ""
        section.ingredients = [
            .init(belongsTo: section, amount: "4", measurement: .cup, name: "water"),
            .init(belongsTo: section, amount: "16", measurement: .ounce, name: "cherry tomatoes (halved)"),
            .init(belongsTo: section, amount: "4", measurement: .item, name: "garlic cloves (minced)"),
            .init(belongsTo: section, amount: "3", measurement: .tablespoon, name: "olive oil"),
            .init(belongsTo: section, amount: "2", measurement: .teaspoon, name: "kosher salt (plus more to taste)"),
            .init(belongsTo: section, amount: "8", measurement: .ounce, name: "spaghetti"),
            .init(belongsTo: section, amount: "2", measurement: .teaspoon, name: "lemon zest"),
            .init(belongsTo: section, amount: "1/4", measurement: .teaspoon, name: "crushed red pepper (plus more to taste)"),
            .init(belongsTo: section, amount: "4", measurement: .cup, name: "greens (arugula, baby spinach and/or Swiss chard)"),
            .init(belongsTo: section, amount: "1/2", measurement: .cup, name: "Parmesan (grated, plus more for serving)"),
            .init(belongsTo: section, amount: "8", measurement: .item, name: "basil leaves (fresh, for garnish)")
        ]
        section.steps = [
            .init(belongsTo: section, text: "Bring the water to a boil in a kettle or small saucepan"),
            .init(belongsTo: section, text: "Meanwhile, heat the olive oil in a large skillet on medium heat. Add the garlic cloves and crushed red pepper and cook until fragrant, about 1 minute"),
            .init(belongsTo: section, text: "Add the cherry tomatoes and kosher salt and stir. Then lay the spaghetti on top and sprinkle with the lemon zest"),
            .init(belongsTo: section, text: "Pour in enough of the water to cover the spaghetti and bring to a boil. Cover and cook for about 6 minutes, stirring halfway through"),
            .init(belongsTo: section, text: "Now, remove the lid and cook for another 4-5 minutes, stirring occasionally. Smash some of the cherry tomatoes against the side of the pan to thicken the sauce"),
            .init(belongsTo: section, text: "Stir in the greens and Parmesan and cook until the sauce is creamy and the spaghetti is al dente"),
            .init(belongsTo: section, text: "Season with more kosher salt and crushed red pepper to taste and serve garnished with basil leaves and more Parmesan")
        ]

        return recipe
    }()
}
