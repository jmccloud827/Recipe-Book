import SwiftUI

extension Recipe {
    @MainActor static let chipotleBurritoBowl: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Copycat Chipotle Burrito Bowl"
        recipe.servings = 4
        recipe.prepTimeInMinutes = 30
        recipe.cookTimeInMinutes = 35
        recipe.tags = [.lunch, .dinner, .mainDish]
        recipe.customTags = ["Tex-Mex", "Meal Prep"]
        recipe.photo = UIImage(resource: .chipotleBurritoBowl).pngData()
        recipe.notes = "The chicken needs at least 4 hours in the marinade, so I like to start it the night before. Leftovers keep in the fridge for up to 4 days"

        let marinadeSection = Section(belongsTo: recipe)
        marinadeSection.name = "Marinade"
        marinadeSection.ingredients = [
            .init(belongsTo: marinadeSection, amount: "1/2", measurement: .item, name: "red onion (medium, coarsely chopped)"),
            .init(belongsTo: marinadeSection, amount: "3", measurement: .item, name: "garlic cloves (coarsely chopped)"),
            .init(belongsTo: marinadeSection, amount: "1/3", measurement: .cup, name: "adobo sauce (from a 7 ounce can of chipotle peppers in adobo)"),
            .init(belongsTo: marinadeSection, amount: "1/4", measurement: .cup, name: "water"),
            .init(belongsTo: marinadeSection, amount: "2", measurement: .tablespoon, name: "vegetable oil"),
            .init(belongsTo: marinadeSection, amount: "1", measurement: .tablespoon, name: "chili powder"),
            .init(belongsTo: marinadeSection, amount: "2", measurement: .teaspoon, name: "kosher salt"),
            .init(belongsTo: marinadeSection, amount: "1", measurement: .teaspoon, name: "cumin (ground)"),
            .init(belongsTo: marinadeSection, amount: "1", measurement: .teaspoon, name: "oregano (dried)"),
            .init(belongsTo: marinadeSection, amount: "1/2", measurement: .teaspoon, name: "black pepper (freshly ground)"),
            .init(belongsTo: marinadeSection, amount: "2", measurement: .pound, name: "chicken breasts (boneless and skinless, or thighs)")
        ]
        marinadeSection.steps = [
            .init(belongsTo: marinadeSection, text: "Add the red onion and garlic cloves to a blender. Then add the adobo sauce, water, vegetable oil, chili powder, kosher salt, cumin, oregano, and black pepper and blend until smooth. Save the chipotles for another use"),
            .init(belongsTo: marinadeSection, text: "If using chicken breasts slice them in half horizontally so they cook evenly. Thighs can go in as is"),
            .init(belongsTo: marinadeSection, text: "Add the chicken and marinade to a large zip-top bag, seal, and refrigerate for at least 4 hours or overnight")
        ]

        let riceSection = Section(belongsTo: recipe)
        riceSection.name = "Rice"
        riceSection.ingredients = [
            .init(belongsTo: riceSection, amount: "1", measurement: .cup, name: "rice (long-grain white)"),
            .init(belongsTo: riceSection, amount: "1", measurement: .bunch, name: "cilantro (large, finely chopped to make 1 cup)"),
            .init(belongsTo: riceSection, amount: "1", measurement: .item, name: "garlic clove (minced)"),
            .init(belongsTo: riceSection, amount: "1", measurement: .item, name: "lime (large, zested and juiced)"),
            .init(belongsTo: riceSection, amount: "2", measurement: .tablespoon, name: "vegetable oil"),
            .init(belongsTo: riceSection, amount: "1 1/3", measurement: .cup, name: "water"),
            .init(belongsTo: riceSection, amount: "1", measurement: .teaspoon, name: "kosher salt (plus more to taste)")
        ]
        riceSection.steps = [
            .init(belongsTo: riceSection, text: "Rinse the rice in a fine-mesh strainer for about 15 seconds and let it drain"),
            .init(belongsTo: riceSection, text: "Chop the cilantro and mince the garlic clove. Then zest and juice the lime and set aside"),
            .init(belongsTo: riceSection, text: "Heat the vegetable oil in a medium saucepan on medium heat. Add the rice and garlic clove and cook, stirring constantly, about 3-4 minutes"),
            .init(belongsTo: riceSection, text: "Add the water, half of the cilantro, and kosher salt and bring to a boil. Then cover, reduce heat to low, and cook for 15-17 minutes. While the rice cooks move on to the Chicken section"),
            .init(belongsTo: riceSection, text: "Remove from heat and let it steam, still covered, for 10 minutes"),
            .init(belongsTo: riceSection, text: "Fluff the rice with a fork and stir in the rest of the cilantro and the lime zest and juice")
        ]

        let chickenSection = Section(belongsTo: recipe)
        chickenSection.name = "Chicken"
        chickenSection.ingredients = [
            .init(belongsTo: chickenSection, amount: "1", measurement: .item, name: "marinated chicken (from Marinade section)"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .tablespoon, name: "vegetable oil (plus more for each batch)"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .cup, name: "corn (fresh, frozen or canned and drained)"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .item, name: "lime wedge"),
            .init(belongsTo: chickenSection, amount: "1", measurement: .pinch, name: "kosher salt")
        ]
        chickenSection.steps = [
            .init(belongsTo: chickenSection, text: "Heat a large cast iron skillet or grill pan on medium-high heat. Take the marinated chicken out of the bag and wipe off the extra marinade"),
            .init(belongsTo: chickenSection, text: "Add the vegetable oil and as much chicken as fits without crowding. Cook until charred and 165°F inside, about 3-4 minutes per side"),
            .init(belongsTo: chickenSection, text: "Move to a cutting board and repeat with the rest, adding a little more vegetable oil each batch"),
            .init(belongsTo: chickenSection, text: "Add the corn to the hot skillet and cook until blistered, about 3-4 minutes. Finish with a squeeze of the lime wedge and the kosher salt")
        ]

        let bowlsSection = Section(belongsTo: recipe)
        bowlsSection.name = "Bowls"
        bowlsSection.ingredients = [
            .init(belongsTo: bowlsSection, amount: "1", measurement: .item, name: "rice (from Rice section)"),
            .init(belongsTo: bowlsSection, amount: "1", measurement: .item, name: "chicken (from Chicken section)"),
            .init(belongsTo: bowlsSection, amount: "1", measurement: .can, name: "black beans (or pinto, about 15 ounces)"),
            .init(belongsTo: bowlsSection, amount: "1/4", measurement: .teaspoon, name: "cumin (ground)"),
            .init(belongsTo: bowlsSection, amount: "1/4", measurement: .teaspoon, name: "garlic powder"),
            .init(belongsTo: bowlsSection, amount: "1", measurement: .pinch, name: "kosher salt"),
            .init(belongsTo: bowlsSection, amount: "4", measurement: .ounce, name: "cheddar (or Monterey Jack or Mexican blend)"),
            .init(belongsTo: bowlsSection, amount: "1/2", measurement: .item, name: "romaine lettuce (medium head)"),
            .init(belongsTo: bowlsSection, amount: "1", measurement: .item, name: "avocado (ripe, or guacamole)"),
            .init(belongsTo: bowlsSection, amount: "1/2", measurement: .cup, name: "sour cream"),
            .init(belongsTo: bowlsSection, amount: "1", measurement: .item, name: "charred corn (from Chicken section)"),
            .init(belongsTo: bowlsSection, amount: "1", measurement: .cup, name: "pico de gallo (or your favorite salsa)")
        ]
        bowlsSection.steps = [
            .init(belongsTo: bowlsSection, text: "While the rice steams, drain and rinse the black beans. Add to a small saucepan with the cumin, garlic powder, and kosher salt and warm on medium-low heat for 4-5 minutes"),
            .init(belongsTo: bowlsSection, text: "Shred the cheddar, slice the romaine lettuce, dice the avocado, and cut the chicken into bite-sized pieces"),
            .init(belongsTo: bowlsSection, text: "Divide the rice and black beans between 4 bowls. Then top with the chicken, cheddar, romaine lettuce, avocado, sour cream, charred corn, and pico de gallo if your heart so desires")
        ]

        return recipe
    }()
}
