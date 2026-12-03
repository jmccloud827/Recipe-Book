import SwiftUI

extension Recipe {
    @MainActor static let sheetPanSalmonAndAsparagus: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Sheet Pan Salmon and Asparagus"
        recipe.servings = 6
        recipe.prepTimeInMinutes = 15
        recipe.cookTimeInMinutes = 15
        recipe.tags = [.dinner, .mainDish]
        recipe.customTags = ["Seafood", "Sheet Pan"]
        recipe.photo = UIImage(resource: .sheetPanSalmonAndAsparagus).pngData()
        recipe.notes = "Forgot to soften the butter? Seal the wrapped stick in a ziploc bag and sink it in warm water for 10-15 minutes and you're good to go"

        let sheetPanSection = Section(belongsTo: recipe)
        sheetPanSection.name = "Sheet Pan"
        sheetPanSection.ingredients = [
            .init(belongsTo: sheetPanSection, amount: "2", measurement: .pound, name: "salmon fillets (cut into 6 portions, about 6 ounces each)"),
            .init(belongsTo: sheetPanSection, amount: "2", measurement: .pound, name: "asparagus (fibrous ends removed)"),
            .init(belongsTo: sheetPanSection, amount: "1", measurement: .tablespoon, name: "olive oil"),
            .init(belongsTo: sheetPanSection, amount: "1", measurement: .pinch, name: "kosher salt (to taste)"),
            .init(belongsTo: sheetPanSection, amount: "1", measurement: .pinch, name: "black pepper (to taste)")
        ]
        sheetPanSection.steps = [
            .init(belongsTo: sheetPanSection, text: "Preheat oven to 450°F with the rack in the top third"),
            .init(belongsTo: sheetPanSection, text: "Line a large baking sheet with parchment paper and trim it so it doesn't hang over the edges"),
            .init(belongsTo: sheetPanSection, text: "Place the salmon fillets down the center of the pan and the asparagus along the sides. If the asparagus is thin keep it to the side for now so it doesn't overcook"),
            .init(belongsTo: sheetPanSection, text: "Drizzle the asparagus with olive oil and season everything with kosher salt and black pepper")
        ]

        let butterSection = Section(belongsTo: recipe)
        butterSection.name = "Garlic Butter"
        butterSection.ingredients = [
            .init(belongsTo: butterSection, amount: "6", measurement: .tablespoon, name: "butter (unsalted, softened)"),
            .init(belongsTo: butterSection, amount: "2", measurement: .tablespoon, name: "lemon juice (fresh, from 1 small lemon)"),
            .init(belongsTo: butterSection, amount: "2", measurement: .item, name: "garlic cloves (pressed or minced)"),
            .init(belongsTo: butterSection, amount: "2", measurement: .tablespoon, name: "parsley (fresh, finely chopped)"),
            .init(belongsTo: butterSection, amount: "1", measurement: .teaspoon, name: "sea salt"),
            .init(belongsTo: butterSection, amount: "1/4", measurement: .teaspoon, name: "black pepper")
        ]
        butterSection.steps = [
            .init(belongsTo: butterSection, text: "In a medium bowl mash together the butter, lemon juice, garlic cloves, parsley, sea salt, and black pepper with a fork until combined, about 2-3 minutes")
        ]

        let bakeSection = Section(belongsTo: recipe)
        bakeSection.name = "Bake"
        bakeSection.ingredients = [
            .init(belongsTo: bakeSection, amount: "1", measurement: .item, name: "garlic butter (from Garlic Butter section)"),
            .init(belongsTo: bakeSection, amount: "1", measurement: .item, name: "lemon (small, sliced into rings)")
        ]
        bakeSection.steps = [
            .init(belongsTo: bakeSection, text: "Spread about 3/4 of the garlic butter over the salmon and the rest over the asparagus"),
            .init(belongsTo: bakeSection, text: "Top the salmon with the lemon slices and bake uncovered for 10-12 minutes. If you held back thin asparagus add it halfway through"),
            .init(belongsTo: bakeSection, text: "Switch the oven to broil and cook for another 2-3 minutes until golden on top and the salmon reaches 145°F inside")
        ]

        return recipe
    }()
}
