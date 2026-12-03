import SwiftUI

extension Recipe {
    @MainActor static let antipastoEggRolls: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Antipasto Egg Rolls"
        recipe.servings = 6
        recipe.prepTimeInMinutes = 20
        recipe.cookTimeInMinutes = 20
        recipe.tags = [.appetizer, .snack]
        recipe.customTags = ["Air Fryer"]
        recipe.photo = UIImage(resource: .antipastoEggRolls).pngData()
        recipe.notes = "Capicola is a great swap for the ham if you want even more of an antipasto feel. No air fryer? Bake them at 400°F for about 15-20 minutes, flipping halfway through"

        let dipSection = Section(belongsTo: recipe)
        dipSection.name = "Dip"
        dipSection.ingredients = [
            .init(belongsTo: dipSection, amount: "1/2", measurement: .cup, name: "Italian dressing"),
            .init(belongsTo: dipSection, amount: "2", measurement: .tablespoon, name: "mayo"),
            .init(belongsTo: dipSection, amount: "1", measurement: .tablespoon, name: "pepperoncini brine"),
            .init(belongsTo: dipSection, amount: "1", measurement: .pinch, name: "oregano (dried)")
        ]
        dipSection.steps = [
            .init(belongsTo: dipSection, text: "In a small bowl whisk together the Italian dressing, mayo, pepperoncini brine, and oregano until creamy. Set aside so the flavors can come together")
        ]

        let rollsSection = Section(belongsTo: recipe)
        rollsSection.name = "Egg Rolls"
        rollsSection.ingredients = [
            .init(belongsTo: rollsSection, amount: "12", measurement: .item, name: "egg roll wrappers"),
            .init(belongsTo: rollsSection, amount: "12", measurement: .item, name: "provolone (sliced)"),
            .init(belongsTo: rollsSection, amount: "12", measurement: .item, name: "ham (deli, sliced)"),
            .init(belongsTo: rollsSection, amount: "12", measurement: .item, name: "salami (Genoa, sliced)"),
            .init(belongsTo: rollsSection, amount: "24", measurement: .item, name: "pepperoni (sliced)"),
            .init(belongsTo: rollsSection, amount: "1", measurement: .cup, name: "mozzarella (shredded)"),
            .init(belongsTo: rollsSection, amount: "1", measurement: .cup, name: "pepperoncini (sliced, patted dry)"),
            .init(belongsTo: rollsSection, amount: "1/4", measurement: .cup, name: "Parmesan (freshly grated)"),
            .init(belongsTo: rollsSection, amount: "1", measurement: .tablespoon, name: "parsley (fresh, chopped, optional)"),
            .init(belongsTo: rollsSection, amount: "", measurement: .item, name: "cooking spray")
        ]
        rollsSection.steps = [
            .init(belongsTo: rollsSection, text: "Preheat the air fryer to 350°F for about 3-5 minutes"),
            .init(belongsTo: rollsSection, text: "While that heats up, pat the pepperoncini dry with a paper towel so they don't make everything soggy"),
            .init(belongsTo: rollsSection, text: "Lay one of the egg roll wrappers out like a diamond and put a slice of provolone, ham, and salami in the middle. Then top with 2 slices of pepperoni and a little mozzarella and pepperoncini. Don't overfill or they will burst"),
            .init(belongsTo: rollsSection, text: "Fold the bottom corner over the filling, fold in the sides, and wrap it up tight. Brush the last corner with a little water to seal, then repeat with the rest of the egg roll wrappers"),
            .init(belongsTo: rollsSection, text: "Coat the basket with cooking spray and add them seam side down, leaving some space between each one. Give the tops a quick spray too"),
            .init(belongsTo: rollsSection, text: "Air fry for 8-10 minutes until golden and crispy, flipping halfway through. You will probably need to do a couple batches"),
            .init(belongsTo: rollsSection, text: "Let them rest for 2 minutes, then top with the Parmesan and parsley and serve with the dip")
        ]

        recipe.sections = [dipSection, rollsSection]
        return recipe
    }()
}
