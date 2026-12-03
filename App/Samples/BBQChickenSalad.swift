import SwiftUI

extension Recipe {
    @MainActor static let bbqChickenSalad: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Honey BBQ Chicken Salad"
        recipe.servings = 4
        recipe.prepTimeInMinutes = 15
        recipe.cookTimeInMinutes = 15
        recipe.tags = [.lunch, .dinner, .salad, .mainDish]
        recipe.customTags = ["BBQ"]
        recipe.photo = UIImage(resource: .bbqChickenSalad).pngData()
        recipe.notes = "The dressing doubles as a dip for chicken tenders or chopped veggies, so I like to make a little extra. Leftovers keep in an airtight container in the fridge for up to 3 days"

        let dressingSection = Section(belongsTo: recipe)
        dressingSection.name = "Dressing"
        dressingSection.ingredients = [
            .init(belongsTo: dressingSection, amount: "2/3", measurement: .cup, name: "honey BBQ sauce"),
            .init(belongsTo: dressingSection, amount: "1/3", measurement: .cup, name: "ranch")
        ]
        dressingSection.steps = [
            .init(belongsTo: dressingSection, text: "Whisk together the honey BBQ sauce and ranch until smooth, then set aside")
        ]

        let chickenSection = Section(belongsTo: recipe)
        chickenSection.name = "Chicken"
        chickenSection.ingredients = [
            .init(belongsTo: chickenSection, amount: "1", measurement: .pound, name: "chicken breasts (boneless and skinless)"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .tablespoon, name: "chipotle BBQ rub"),
            .init(belongsTo: chickenSection, amount: "1/2", measurement: .teaspoon, name: "kosher salt"),
            .init(belongsTo: chickenSection, amount: "1/4", measurement: .teaspoon, name: "black pepper"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .tablespoon, name: "olive oil")
        ]
        chickenSection.steps = [
            .init(belongsTo: chickenSection, text: "Cut the chicken breasts into bite-sized pieces and season with the chipotle BBQ rub, kosher salt, and black pepper"),
            .init(belongsTo: chickenSection, text: "Heat the olive oil in a cast iron skillet on medium-high heat, then add the chicken and cook until browned and 165°F inside, about 7-8 minutes")
        ]

        let saladSection = Section(belongsTo: recipe)
        saladSection.name = "Salad"
        saladSection.ingredients = [
            .init(belongsTo: saladSection, amount: "5", measurement: .ounce, name: "spring mix"),
            .init(belongsTo: saladSection, amount: "1", measurement: .cup, name: "tortilla strips"),
            .init(belongsTo: saladSection, amount: "1", measurement: .teaspoon, name: "Desert Heat rub"),
            .init(belongsTo: saladSection, amount: "1", measurement: .cup, name: "cheddar (shredded)"),
            .init(belongsTo: saladSection, amount: "1", measurement: .cup, name: "pico de gallo"),
            .init(belongsTo: saladSection, amount: "1", measurement: .item, name: "chicken (from Chicken section)"),
            .init(belongsTo: saladSection, amount: "1", measurement: .item, name: "dressing (from Dressing section)")
        ]
        saladSection.steps = [
            .init(belongsTo: saladSection, text: "While the chicken is cooking, toss the tortilla strips with the Desert Heat rub"),
            .init(belongsTo: saladSection, text: "Add the spring mix to a large bowl and top with the cheddar, pico de gallo, and tortilla strips"),
            .init(belongsTo: saladSection, text: "Top with the chicken, pour the dressing over the top, and toss together. Serve right away")
        ]

        return recipe
    }()
}
