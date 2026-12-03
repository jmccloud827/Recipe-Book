import SwiftUI

extension Recipe {
    @MainActor static let rotisserieChickenNoodleSoup: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Rotisserie Chicken Noodle Soup"
        recipe.servings = 6
        recipe.prepTimeInMinutes = 15
        recipe.cookTimeInMinutes = 25
        recipe.tags = [.dinner, .mainDish, .soup]
        recipe.customTags = ["One Pot"]
        recipe.photo = UIImage(resource: .rotisserieChickenNoodleSoup).pngData()
        recipe.notes = "If you're planning on leftovers, cook the egg noodles separately and add them to each bowl so they don't soak up all the broth overnight. Any leftover chicken works here too, it doesn't have to be rotisserie"

        let methodSection = Section(belongsTo: recipe)
        methodSection.name = ""
        methodSection.ingredients = [
            .init(belongsTo: methodSection, amount: "2", measurement: .tablespoon, name: "olive oil"),
            .init(belongsTo: methodSection, amount: "1", measurement: .item, name: "yellow onion (chopped)"),
            .init(belongsTo: methodSection, amount: "3", measurement: .item, name: "carrots (thinly sliced)"),
            .init(belongsTo: methodSection, amount: "2", measurement: .item, name: "celery stalks (chopped)"),
            .init(belongsTo: methodSection, amount: "2", measurement: .item, name: "garlic cloves (minced)"),
            .init(belongsTo: methodSection, amount: "1", measurement: .item, name: "rotisserie chicken"),
            .init(belongsTo: methodSection, amount: "8", measurement: .cup, name: "broth (lower sodium chicken)"),
            .init(belongsTo: methodSection, amount: "1", measurement: .teaspoon, name: "Italian seasoning"),
            .init(belongsTo: methodSection, amount: "2", measurement: .item, name: "bay leaves"),
            .init(belongsTo: methodSection, amount: "1", measurement: .pinch, name: "salt (to taste)"),
            .init(belongsTo: methodSection, amount: "1", measurement: .pinch, name: "pepper (black, to taste)"),
            .init(belongsTo: methodSection, amount: "2", measurement: .cup, name: "egg noodles (wide)"),
            .init(belongsTo: methodSection, amount: "1", measurement: .pinch, name: "parsley (fresh, chopped)")
        ]
        methodSection.steps = [
            .init(belongsTo: methodSection, text: "Pull the meat off the rotisserie chicken and shred it"),
            .init(belongsTo: methodSection, text: "Heat the olive oil in a large pot on medium-high heat. Add the yellow onion, carrots, and celery stalks and cook until starting to soften, about 6-7 minutes. Then add the garlic cloves and cook for 1 minute"),
            .init(belongsTo: methodSection, text: "Next, add the broth, Italian seasoning, and bay leaves and bring to a boil. Reduce heat to medium and let simmer for 6 minutes"),
            .init(belongsTo: methodSection, text: "Now, reduce heat to medium-low and add the egg noodles and rotisserie chicken. Cook until the egg noodles are tender, about 6-8 minutes"),
            .init(belongsTo: methodSection, text: "Remove the bay leaves and season with salt and pepper to taste. Serve garnished with parsley")
        ]

        return recipe
    }()
}
