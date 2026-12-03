import SwiftUI

extension Recipe {
    @MainActor static let butterscotchChipCookies: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Butterscotch Chip Cookies"
        recipe.servings = 36
        recipe.prepTimeInMinutes = 40
        recipe.cookTimeInMinutes = 10
        recipe.tags = [.dessert, .bakedGoods]
        recipe.customTags = ["Cookies"]
        recipe.photo = UIImage(resource: .butterscotchChipCookies).pngData()
        recipe.notes = "Chocolate or white chocolate chips work great if you want to mix it up. The dough keeps in the fridge for a couple days too, so you can bake a few at a time whenever the craving hits"

        let doughSection = Section(belongsTo: recipe)
        doughSection.name = "Dough"
        doughSection.ingredients = [
            .init(belongsTo: doughSection, amount: "1", measurement: .cup, name: "butter (softened)"),
            .init(belongsTo: doughSection, amount: "1", measurement: .cup, name: "brown sugar (packed)"),
            .init(belongsTo: doughSection, amount: "1/2", measurement: .cup, name: "granulated sugar"),
            .init(belongsTo: doughSection, amount: "1", measurement: .teaspoon, name: "vanilla extract"),
            .init(belongsTo: doughSection, amount: "2", measurement: .item, name: "eggs"),
            .init(belongsTo: doughSection, amount: "2 1/2", measurement: .cup, name: "flour (all purpose, spooned and leveled)"),
            .init(belongsTo: doughSection, amount: "1", measurement: .teaspoon, name: "baking soda"),
            .init(belongsTo: doughSection, amount: "1", measurement: .teaspoon, name: "salt"),
            .init(belongsTo: doughSection, amount: "1/2", measurement: .teaspoon, name: "cinnamon (ground)"),
            .init(belongsTo: doughSection, amount: "1", measurement: .packet, name: "butterscotch chips (11 oz bag)")
        ]
        doughSection.steps = [
            .init(belongsTo: doughSection, text: "In a large bowl cream the butter, brown sugar, granulated sugar, and vanilla extract with a mixer until light and fluffy, about 2 minutes. Then add the eggs and mix until combined"),
            .init(belongsTo: doughSection, text: "In a separate bowl whisk together the flour, baking soda, salt, and cinnamon"),
            .init(belongsTo: doughSection, text: "Slowly add the dry mixture to the wet mixture and mix on low until just combined. Then fold in the butterscotch chips"),
            .init(belongsTo: doughSection, text: "Cover the bowl and chill the dough in the fridge for 30-45 minutes. This keeps the cookies soft in the middle")
        ]

        let bakeSection = Section(belongsTo: recipe)
        bakeSection.name = "Bake"
        bakeSection.ingredients = [
            .init(belongsTo: bakeSection, amount: "", measurement: .item, name: "cooking spray (or parchment paper)")
        ]
        bakeSection.steps = [
            .init(belongsTo: bakeSection, text: "Preheat oven to 350°F and line a baking sheet with parchment paper or cooking spray"),
            .init(belongsTo: bakeSection, text: "Roll heaping tablespoons of dough into balls and place them about an inch apart"),
            .init(belongsTo: bakeSection, text: "Bake for about 10 minutes, until the edges start to turn golden. They will look a little underdone in the middle but will finish baking on the pan"),
            .init(belongsTo: bakeSection, text: "Let them cool on the pan for 5 minutes before moving them")
        ]

        recipe.sections = [doughSection, bakeSection]
        return recipe
    }()
}
