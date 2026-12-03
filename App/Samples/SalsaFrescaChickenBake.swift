import SwiftUI

extension Recipe {
    @MainActor static let salsaFrescaChickenBake: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Salsa Fresca Chicken Bake"
        recipe.servings = 4
        recipe.prepTimeInMinutes = 20
        recipe.cookTimeInMinutes = 25
        recipe.tags = [.dinner, .mainDish]
        recipe.customTags = ["Casserole", "Tex-Mex"]
        recipe.photo = UIImage(resource: .salsaFrescaChickenBake).pngData()
        recipe.notes = "Not a fan of spice? Swap the jalapeño for a bell pepper and the pepper jack for mozzarella. Leftovers are great stuffed into tortillas with some sour cream and avocado"

        let tomatoSection = Section(belongsTo: recipe)
        tomatoSection.name = "Tomato Mix"
        tomatoSection.ingredients = [
            .init(belongsTo: tomatoSection, amount: "2", measurement: .cup, name: "cherry tomatoes (diced)"),
            .init(belongsTo: tomatoSection, amount: "1/2", measurement: .teaspoon, name: "kosher salt"),
            .init(belongsTo: tomatoSection, amount: "1", measurement: .item, name: "white onion (medium, chopped)"),
            .init(belongsTo: tomatoSection, amount: "1", measurement: .item, name: "jalapeño (large, chopped)"),
            .init(belongsTo: tomatoSection, amount: "1", measurement: .bunch, name: "cilantro (chopped)"),
            .init(belongsTo: tomatoSection, amount: "1/2", measurement: .item, name: "lime (juiced)")
        ]
        tomatoSection.steps = [
            .init(belongsTo: tomatoSection, text: "Toss the cherry tomatoes with the kosher salt in a strainer and let them drain for 10-15 minutes so the bake doesn't get watery"),
            .init(belongsTo: tomatoSection, text: "Preheat oven to 400°F and spray a 9x13 casserole dish with cooking spray"),
            .init(belongsTo: tomatoSection, text: "In a bowl mix the cherry tomatoes, white onion, jalapeño, cilantro, and lime juice")
        ]

        let chickenSection = Section(belongsTo: recipe)
        chickenSection.name = "Chicken"
        chickenSection.ingredients = [
            .init(belongsTo: chickenSection, amount: "2", measurement: .pound, name: "chicken breast (boneless and skinless, diced)"),
            .init(belongsTo: chickenSection, amount: "1 1/2", measurement: .teaspoon, name: "kosher salt"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .teaspoon, name: "cumin"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .teaspoon, name: "chili powder"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .teaspoon, name: "paprika (or smoked paprika)"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .tablespoon, name: "garlic powder"),
            .init(belongsTo: chickenSection, amount: "1/4", measurement: .teaspoon, name: "red chili flakes"),
            .init(belongsTo: chickenSection, amount: "1/4", measurement: .teaspoon, name: "black pepper"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .item, name: "tomato mix (from Tomato Mix section)"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .cup, name: "pepper jack (shredded)"),
            .init(belongsTo: chickenSection, amount: "2", measurement: .tablespoon, name: "cilantro (chopped, for garnish)")
        ]
        chickenSection.steps = [
            .init(belongsTo: chickenSection, text: "Add the chicken breast to the casserole dish and season with the kosher salt, cumin, chili powder, paprika, garlic powder, red chili flakes, and black pepper. Toss until coated"),
            .init(belongsTo: chickenSection, text: "Spoon the tomato mix over the chicken and top with the pepper jack"),
            .init(belongsTo: chickenSection, text: "Bake uncovered for 25-30 minutes until the chicken is cooked through. Serve garnished with cilantro")
        ]

        return recipe
    }()
}
