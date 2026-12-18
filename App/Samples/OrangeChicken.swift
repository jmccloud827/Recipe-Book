import SwiftUI

extension Recipe {
    @MainActor static let orangeChicken: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Orange Chicken with Fried Rice and Lo Mein"
        recipe.servings = 6
        recipe.prepTimeInMinutes = 30
        recipe.cookTimeInMinutes = 45
        recipe.tags = [.dinner, .mainDish]
        recipe.customTags = ["Asian", "Takeout"]
        recipe.photo = UIImage(resource: .orangeChicken).pngData()
        recipe.notes = "Chicken thighs work great too. If you'd rather skip frying, spray the coated chicken and air fry it at 400°F for 10-12 minutes"

        let sauceSection = Section(belongsTo: recipe)
        sauceSection.name = "Sauce"
        sauceSection.ingredients = [
            .init(belongsTo: sauceSection, amount: "1 1/2", measurement: .cup, name: "orange juice"),
            .init(belongsTo: sauceSection, amount: "3/4", measurement: .cup, name: "sugar"),
            .init(belongsTo: sauceSection, amount: "3", measurement: .tablespoon, name: "rice vinegar (or white vinegar)"),
            .init(belongsTo: sauceSection, amount: "3", measurement: .tablespoon, name: "soy sauce (or tamari for gluten-free)"),
            .init(belongsTo: sauceSection, amount: "1 1/2", measurement: .teaspoon, name: "ginger (ground)"),
            .init(belongsTo: sauceSection, amount: "3", measurement: .item, name: "garlic cloves (minced)"),
            .init(belongsTo: sauceSection, amount: "3/4", measurement: .teaspoon, name: "red chili flakes"),
            .init(belongsTo: sauceSection, amount: "1 1/2", measurement: .tablespoon, name: "orange zest (from about 1 1/2 oranges)"),
            .init(belongsTo: sauceSection, amount: "1 1/2", measurement: .tablespoon, name: "cornstarch"),
            .init(belongsTo: sauceSection, amount: "3", measurement: .tablespoon, name: "water")
        ]
        sauceSection.steps = [
            .init(belongsTo: sauceSection, text: "In a medium pot on medium-high heat add the orange juice, sugar, rice vinegar, soy sauce, ginger, garlic cloves, and red chili flakes. Let it heat for 3 minutes"),
            .init(belongsTo: sauceSection, text: "While that is heating, whisk the cornstarch and water in a small bowl"),
            .init(belongsTo: sauceSection, text: "Whisk the cornstarch mixture into the pot and cook until thickened, about 5 minutes"),
            .init(belongsTo: sauceSection, text: "Remove from heat and stir in the orange zest. Set aside and warm it back up if it cools too much")
        ]

        let loMeinSection = Section(belongsTo: recipe)
        loMeinSection.name = "Lo Mein"
        loMeinSection.ingredients = [
            .init(belongsTo: loMeinSection, amount: "14", measurement: .ounce, name: "stir fry noodles (or 4 ounces dried lo mein noodles)"),
            .init(belongsTo: loMeinSection, amount: "6", measurement: .tablespoon, name: "sesame oil (divided)"),
            .init(belongsTo: loMeinSection, amount: "1", measurement: .tablespoon, name: "garlic (minced)"),
            .init(belongsTo: loMeinSection, amount: "1/2", measurement: .item, name: "onion (thinly sliced)"),
            .init(belongsTo: loMeinSection, amount: "2", measurement: .item, name: "bell peppers (red and green, thinly sliced)"),
            .init(belongsTo: loMeinSection, amount: "2", measurement: .item, name: "carrots (cut into matchsticks)"),
            .init(belongsTo: loMeinSection, amount: "4", measurement: .cup, name: "broccoli (about 2 medium crowns)"),
            .init(belongsTo: loMeinSection, amount: "4", measurement: .tablespoon, name: "soy sauce"),
            .init(belongsTo: loMeinSection, amount: "2", measurement: .tablespoon, name: "hoisin"),
            .init(belongsTo: loMeinSection, amount: "1/4", measurement: .teaspoon, name: "ginger (ground)"),
            .init(belongsTo: loMeinSection, amount: "2", measurement: .teaspoon, name: "honey"),
            .init(belongsTo: loMeinSection, amount: "1", measurement: .teaspoon, name: "cornstarch"),
            .init(belongsTo: loMeinSection, amount: "1", measurement: .tablespoon, name: "water")
        ]
        loMeinSection.steps = [
            .init(belongsTo: loMeinSection, text: "If using dried noodles cook according to the package and drain. The stir fry noodles are already cooked so you can skip this"),
            .init(belongsTo: loMeinSection, text: "In a small bowl whisk the soy sauce, hoisin, ginger, honey, cornstarch, water, and 4 tablespoons of the sesame oil"),
            .init(belongsTo: loMeinSection, text: "Heat 1 tablespoon of the sesame oil in a large wok on high heat. Add the onion and garlic and cook until soft, about 2-5 minutes"),
            .init(belongsTo: loMeinSection, text: "Next, add the bell peppers, carrots, broccoli, and the last tablespoon of sesame oil. Cover and cook, stirring occasionally, until soft, about 5-7 minutes"),
            .init(belongsTo: loMeinSection, text: "Add the stir fry noodles, pour the hoisin mixture over the top, and toss until it thickens, about 1-2 minutes"),
            .init(belongsTo: loMeinSection, text: "Move to a serving bowl and wipe out the wok for the fried rice")
        ]

        let riceSection = Section(belongsTo: recipe)
        riceSection.name = "Fried Rice"
        riceSection.ingredients = [
            .init(belongsTo: riceSection, amount: "1/2", measurement: .item, name: "onion (diced)"),
            .init(belongsTo: riceSection, amount: "3", measurement: .item, name: "garlic cloves (minced)"),
            .init(belongsTo: riceSection, amount: "2", measurement: .item, name: "scallions (thinly sliced)"),
            .init(belongsTo: riceSection, amount: "2 1/3", measurement: .tablespoon, name: "vegetable oil (divided)"),
            .init(belongsTo: riceSection, amount: "1", measurement: .cup, name: "peas and carrots (frozen, do not thaw)"),
            .init(belongsTo: riceSection, amount: "4", measurement: .cup, name: "rice (cooked, cold and preferably day-old, about 1 1/3 cups uncooked)"),
            .init(belongsTo: riceSection, amount: "2", measurement: .tablespoon, name: "soy sauce"),
            .init(belongsTo: riceSection, amount: "1 1/2", measurement: .teaspoon, name: "kosher salt (plus more to taste)"),
            .init(belongsTo: riceSection, amount: "3/4", measurement: .teaspoon, name: "black pepper (ground, plus more to taste)"),
            .init(belongsTo: riceSection, amount: "2", measurement: .item, name: "eggs"),
            .init(belongsTo: riceSection, amount: "3/4", measurement: .teaspoon, name: "sesame oil (toasted)")
        ]
        riceSection.steps = [
            .init(belongsTo: riceSection, text: "Heat 2 tablespoons of the vegetable oil in the wok on medium-high heat. Add the onion and cook until soft, about 3-4 minutes"),
            .init(belongsTo: riceSection, text: "Add the garlic cloves and the peas and carrots and stir-fry for about 2 minutes"),
            .init(belongsTo: riceSection, text: "Next, add the rice, breaking up any clumps, and stir in the soy sauce, kosher salt, and black pepper"),
            .init(belongsTo: riceSection, text: "Push everything to one side, add the last teaspoon of vegetable oil to the empty side, and scramble the eggs until almost set"),
            .init(belongsTo: riceSection, text: "Remove from heat and stir the eggs into the rice. Drizzle with the sesame oil and season with more kosher salt and black pepper to taste"),
            .init(belongsTo: riceSection, text: "Top with the scallions")
        ]

        let chickenSection = Section(belongsTo: recipe)
        chickenSection.name = "Chicken"
        chickenSection.ingredients = [
            .init(belongsTo: chickenSection, amount: "4", measurement: .item, name: "chicken breasts (or thighs, boneless, skinless, cut into bite-size pieces)"),
            .init(belongsTo: chickenSection, amount: "3", measurement: .item, name: "eggs"),
            .init(belongsTo: chickenSection, amount: "1/3", measurement: .cup, name: "cornstarch"),
            .init(belongsTo: chickenSection, amount: "1/3", measurement: .cup, name: "flour"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .pinch, name: "salt"),
            .init(belongsTo: chickenSection, amount: "4", measurement: .cup, name: "vegetable oil (for frying)"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .item, name: "sauce (from Sauce section)"),
            .init(belongsTo: chickenSection, amount: "2", measurement: .item, name: "green onions (sliced)"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .pinch, name: "orange zest (for garnish)")
        ]
        chickenSection.steps = [
            .init(belongsTo: chickenSection, text: "Heat 2-3 inches of vegetable oil in a heavy pot on medium-high heat until it reaches 350°F"),
            .init(belongsTo: chickenSection, text: "While that heats, mix the flour, cornstarch, and salt in a shallow dish. In another shallow dish whisk the eggs"),
            .init(belongsTo: chickenSection, text: "Dip the chicken in the eggs and then the flour mixture and set on a plate"),
            .init(belongsTo: chickenSection, text: "Working in batches, fry the chicken for about 2 minutes until light golden and move to a paper towel lined plate"),
            .init(belongsTo: chickenSection, text: "Once it is all fried, let it rest for 2-3 minutes. Then fry again in batches for about 1 minute until deep golden and crispy"),
            .init(belongsTo: chickenSection, text: "Toss the chicken with the sauce and serve garnished with green onions and orange zest if your heart so desires")
        ]

        return recipe
    }()
}
