import SwiftUI

extension Recipe {
    @MainActor static let southwestSalad: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Southwest Salad"
        recipe.servings = 2
        recipe.prepTimeInMinutes = 15
        recipe.cookTimeInMinutes = 15
        recipe.tags = [.lunch, .dinner, .salad, .mainDish]
        recipe.customTags = ["Tex-Mex"]
        recipe.photo = UIImage(resource: .southwestSalad).pngData()
        recipe.notes = "Don't touch the chicken while it sears so it gets a good crust. The extra dressing keeps in the fridge for up to a week"

        let dressingSection = Section(belongsTo: recipe)
        dressingSection.name = "Dressing"
        dressingSection.ingredients = [
            .init(belongsTo: dressingSection, amount: "3/4", measurement: .cup, name: "cilantro (packed leaves)"),
            .init(belongsTo: dressingSection, amount: "1/2", measurement: .cup, name: "Greek yogurt (plain, or sour cream or mayo)"),
            .init(belongsTo: dressingSection, amount: "4", measurement: .tablespoon, name: "olive oil"),
            .init(belongsTo: dressingSection, amount: "3", measurement: .tablespoon, name: "lime juice"),
            .init(belongsTo: dressingSection, amount: "3", measurement: .item, name: "garlic cloves"),
            .init(belongsTo: dressingSection, amount: "1", measurement: .teaspoon, name: "honey (or 1/2 teaspoon sugar)"),
            .init(belongsTo: dressingSection, amount: "2", measurement: .item, name: "green onions (or a seeded jalapeño)"),
            .init(belongsTo: dressingSection, amount: "1/2", measurement: .teaspoon, name: "salt"),
            .init(belongsTo: dressingSection, amount: "1/2", measurement: .teaspoon, name: "pepper")
        ]
        dressingSection.steps = [
            .init(belongsTo: dressingSection, text: "Add the cilantro, Greek yogurt, olive oil, lime juice, garlic cloves, honey, green onions, salt, and pepper to a food processor and blend until smooth"),
            .init(belongsTo: dressingSection, text: "Put it in the fridge to chill for 20 minutes while you make the rest")
        ]

        let chickenSection = Section(belongsTo: recipe)
        chickenSection.name = "Chicken"
        chickenSection.ingredients = [
            .init(belongsTo: chickenSection, amount: "1", measurement: .item, name: "chicken breast (small, butterflied)"),
            .init(belongsTo: chickenSection, amount: "2", measurement: .tablespoon, name: "taco seasoning"),
            .init(belongsTo: chickenSection, amount: "2", measurement: .tablespoon, name: "olive oil (or vegetable or canola)")
        ]
        chickenSection.steps = [
            .init(belongsTo: chickenSection, text: "Butterfly the chicken breast by slicing it in half horizontally so it cooks evenly"),
            .init(belongsTo: chickenSection, text: "Heat the olive oil in a cast iron skillet on medium-high heat and season both sides of the chicken with the taco seasoning"),
            .init(belongsTo: chickenSection, text: "Add the chicken to the skillet and sear without moving it for 5 minutes. Then flip and cook for another 4-5 minutes"),
            .init(belongsTo: chickenSection, text: "Let it rest for 5 minutes then slice into strips")
        ]

        let saladSection = Section(belongsTo: recipe)
        saladSection.name = "Salad"
        saladSection.ingredients = [
            .init(belongsTo: saladSection, amount: "3", measurement: .cup, name: "romaine lettuce (chopped)"),
            .init(belongsTo: saladSection, amount: "1/2", measurement: .cup, name: "corn"),
            .init(belongsTo: saladSection, amount: "1/2", measurement: .cup, name: "black beans (drained and rinsed)"),
            .init(belongsTo: saladSection, amount: "1", measurement: .item, name: "avocado (diced)"),
            .init(belongsTo: saladSection, amount: "1/2", measurement: .cup, name: "Mexican cheese (shredded)"),
            .init(belongsTo: saladSection, amount: "1/4", measurement: .cup, name: "dressing (from Dressing section)")
        ]
        saladSection.steps = [
            .init(belongsTo: saladSection, text: "Split the romaine lettuce between two bowls and top with the corn, black beans, avocado, and Mexican cheese"),
            .init(belongsTo: saladSection, text: "Add the sliced chicken and drizzle with the dressing")
        ]

        return recipe
    }()
}
