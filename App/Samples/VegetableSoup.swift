import SwiftUI

extension Recipe {
    @MainActor static let vegetableSoup: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Vegetable Soup"
        recipe.servings = 8
        recipe.prepTimeInMinutes = 15
        recipe.cookTimeInMinutes = 45
        recipe.tags = [.dinner, .lunch, .soup, .vegetarian]
        recipe.customTags = ["One Pot"]
        recipe.photo = UIImage(resource: .vegetableSoup).pngData()
        recipe.notes = "Use vegetable broth to keep it vegetarian. It freezes really well so don't be afraid to make the whole pot"

        let methodSection = Section(belongsTo: recipe)
        methodSection.name = ""
        methodSection.ingredients = [
            .init(belongsTo: methodSection, amount: "2", measurement: .tablespoon, name: "olive oil"),
            .init(belongsTo: methodSection, amount: "1", measurement: .item, name: "yellow onion (chopped)"),
            .init(belongsTo: methodSection, amount: "5", measurement: .item, name: "carrots (peeled and chopped)"),
            .init(belongsTo: methodSection, amount: "3", measurement: .item, name: "celery stalks (chopped)"),
            .init(belongsTo: methodSection, amount: "4", measurement: .item, name: "garlic cloves (minced)"),
            .init(belongsTo: methodSection, amount: "2", measurement: .tablespoon, name: "tomato paste"),
            .init(belongsTo: methodSection, amount: "4", measurement: .can, name: "broth (14.5 oz, low sodium chicken or vegetable)"),
            .init(belongsTo: methodSection, amount: "2", measurement: .can, name: "fire-roasted tomatoes (diced, 14.5 oz, undrained)"),
            .init(belongsTo: methodSection, amount: "3", measurement: .item, name: "Yukon Gold potatoes (medium, peeled and diced 1/2-inch)"),
            .init(belongsTo: methodSection, amount: "1/3", measurement: .cup, name: "parsley (fresh, chopped)"),
            .init(belongsTo: methodSection, amount: "2", measurement: .item, name: "bay leaves"),
            .init(belongsTo: methodSection, amount: "1/2", measurement: .teaspoon, name: "thyme (dried, or 1 tbsp fresh)"),
            .init(belongsTo: methodSection, amount: "1", measurement: .pinch, name: "salt (to taste)"),
            .init(belongsTo: methodSection, amount: "1", measurement: .pinch, name: "pepper (black, to taste)"),
            .init(belongsTo: methodSection, amount: "1 1/2", measurement: .cup, name: "green beans (chopped, frozen or fresh)"),
            .init(belongsTo: methodSection, amount: "1 1/4", measurement: .cup, name: "corn (frozen or fresh)"),
            .init(belongsTo: methodSection, amount: "1", measurement: .cup, name: "peas (frozen or fresh)")
        ]
        methodSection.steps = [
            .init(belongsTo: methodSection, text: "Heat the olive oil in a large pot on medium-high heat. Add the yellow onion, carrots, and celery stalks and cook until browned, about 8-10 minutes"),
            .init(belongsTo: methodSection, text: "Add the garlic cloves and tomato paste and stir until it darkens, about 1 minute"),
            .init(belongsTo: methodSection, text: "Next, add the broth, fire-roasted tomatoes, Yukon Gold potatoes, parsley, bay leaves, thyme, salt, and pepper. Bring to a boil then add the green beans"),
            .init(belongsTo: methodSection, text: "Reduce heat to medium-low, cover, and let simmer until the potatoes are tender, about 20-30 minutes"),
            .init(belongsTo: methodSection, text: "Now, stir in the corn and peas and cook for another 5 minutes. Remove the bay leaves and serve with some Parmesan on top if your heart so desires")
        ]

        return recipe
    }()
}
