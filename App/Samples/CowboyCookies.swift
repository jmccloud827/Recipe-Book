import SwiftUI

extension Recipe {
    @MainActor static let cowboyCookies: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Cowboy Cookies"
        recipe.servings = 35
        recipe.prepTimeInMinutes = 50
        recipe.cookTimeInMinutes = 13
        recipe.tags = [.dessert, .bakedGoods]
        recipe.customTags = ["Cookies"]
        recipe.photo = UIImage(resource: .cowboyCookies).pngData()
        recipe.notes = "Stick with old fashioned oats and sweetened coconut, instant oats and unsweetened coconut make them dry and crumbly. The dough keeps covered in the fridge for up to 5 days if you want to bake them later"

        let methodSection = Section(belongsTo: recipe)
        methodSection.name = ""
        methodSection.ingredients = [
            .init(belongsTo: methodSection, amount: "1", measurement: .cup, name: "butter (unsalted, softened)"),
            .init(belongsTo: methodSection, amount: "1", measurement: .cup, name: "dark brown sugar (packed)"),
            .init(belongsTo: methodSection, amount: "1/2", measurement: .cup, name: "granulated sugar"),
            .init(belongsTo: methodSection, amount: "2", measurement: .item, name: "eggs (large)"),
            .init(belongsTo: methodSection, amount: "2", measurement: .teaspoon, name: "vanilla extract"),
            .init(belongsTo: methodSection, amount: "2", measurement: .cup, name: "flour (all purpose)"),
            .init(belongsTo: methodSection, amount: "1", measurement: .teaspoon, name: "baking soda"),
            .init(belongsTo: methodSection, amount: "3/4", measurement: .teaspoon, name: "salt"),
            .init(belongsTo: methodSection, amount: "1", measurement: .teaspoon, name: "cinnamon (ground, optional)"),
            .init(belongsTo: methodSection, amount: "2", measurement: .cup, name: "oats (old fashioned rolled)"),
            .init(belongsTo: methodSection, amount: "1 1/2", measurement: .cup, name: "coconut (sweetened, shredded)"),
            .init(belongsTo: methodSection, amount: "1 1/2", measurement: .cup, name: "chocolate chips (semisweet, milk or a mix)")
        ]
        methodSection.steps = [
            .init(belongsTo: methodSection, text: "In a large bowl cream the butter, dark brown sugar, and granulated sugar with a mixer until light and fluffy, about 2-3 minutes. Then add the eggs and vanilla extract and mix until combined"),
            .init(belongsTo: methodSection, text: "In a separate bowl whisk together the flour, baking soda, salt, and cinnamon"),
            .init(belongsTo: methodSection, text: "Slowly add the dry mixture to the wet mixture and mix on low until a dough forms"),
            .init(belongsTo: methodSection, text: "Next, stir in the oats, coconut, and chocolate chips with a spatula"),
            .init(belongsTo: methodSection, text: "Cover the bowl and chill the dough in the fridge for at least 30 minutes so the cookies don't spread"),
            .init(belongsTo: methodSection, text: "Preheat oven to 350°F and line a baking sheet with parchment paper"),
            .init(belongsTo: methodSection, text: "Scoop 2 tablespoons of dough at a time and place them 2 inches apart. I like to roll them into balls so they bake up nice and round"),
            .init(belongsTo: methodSection, text: "Bake for 12-14 minutes until the edges are golden. The middles will look a little underdone but will finish baking as they cool on the pan")
        ]

        return recipe
    }()
}
