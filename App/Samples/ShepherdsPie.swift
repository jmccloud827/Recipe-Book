import SwiftUI

extension Recipe {
    @MainActor static let shepherdsPie: Recipe = {
        let recipe = Recipe()
        recipe.sections = []
        recipe.name = "Shepherd's Pie"
        recipe.servings = 6
        recipe.prepTimeInMinutes = 15
        recipe.cookTimeInMinutes = 45
        recipe.tags = [.dinner, .mainDish]
        recipe.customTags = ["Casserole"]
        recipe.photo = UIImage(resource: .shepherdsPie).pngData()
        recipe.notes = "Frozen corn and green beans work instead of canned, just thaw them first. You can assemble it ahead of time and bake it later, it just needs a few extra minutes if it's going in cold"
        
        let potatoesSection = Section(belongsTo: recipe)
        potatoesSection.name = "Potatoes"
        potatoesSection.ingredients = [
            .init(belongsTo: potatoesSection, amount: "2", measurement: .pound, name: "potatoes (russet and gold mix)"),
            .init(belongsTo: potatoesSection, amount: "1", measurement: .pinch, name: "salt"),
            .init(belongsTo: potatoesSection, amount: "8", measurement: .tablespoon, name: "butter"),
            .init(belongsTo: potatoesSection, amount: "1", measurement: .cup, name: "milk"),
            .init(belongsTo: potatoesSection, amount: "1", measurement: .pinch, name: "all purpose seasoning")
        ]
        potatoesSection.steps = [
            .init(belongsTo: potatoesSection, text: "Starting with the potatoes I like to cut them into 1/8ths so they cook evenly. Get a large pot, add the potatoes with some salt, and cover with cold water. Bring to a boil and cook until the potatoes are soft, about 15-20 minutes. While cooking move on to the Meat section"),
            .init(belongsTo: potatoesSection, text: "Drain potatoes and add to a bowl. Add the butter, milk and all purpose seasoning. Mash until smooth")
        ]
        
        let meatSection = Section(belongsTo: recipe)
        meatSection.name = "Meat"
        meatSection.ingredients = [
            .init(belongsTo: meatSection, amount: "1", measurement: .pound, name: "beef (ground)"),
            .init(belongsTo: meatSection, amount: "1", measurement: .tablespoon, name: "A1 sauce"),
            .init(belongsTo: meatSection, amount: "1", measurement: .tablespoon, name: "Worcestershire sauce"),
            .init(belongsTo: meatSection, amount: "1", measurement: .pinch, name: "Lawry's seasoning"),
            .init(belongsTo: meatSection, amount: "1", measurement: .tablespoon, name: "tomato paste"),
            .init(belongsTo: meatSection, amount: "1", measurement: .tablespoon, name: "flour"),
            .init(belongsTo: meatSection, amount: "1", measurement: .cup, name: "beef broth")
        ]
        meatSection.steps = [
            .init(belongsTo: meatSection, text: "Get a medium sized pan and add the beef. Season with Lawry's and cook on medium heat until browned, about 6-8 minutes. Drain grease"),
            .init(belongsTo: meatSection, text: "Stir in the tomato paste and flour and cook for 1 minute"),
            .init(belongsTo: meatSection, text: "Add the beef broth, Worcestershire, and A1 sauce. Let it simmer until it thickens into a gravy, about 5 minutes")
        ]
        
        let ovenSection = Section(belongsTo: recipe)
        ovenSection.name = "Oven"
        ovenSection.ingredients = [
            .init(belongsTo: ovenSection, amount: "1", measurement: .can, name: "corn"),
            .init(belongsTo: ovenSection, amount: "1", measurement: .can, name: "green beans"),
            .init(belongsTo: ovenSection, amount: "1", measurement: .pinch, name: "Lawry's seasoning"),
            .init(belongsTo: ovenSection, amount: "1", measurement: .pinch, name: "all purpose seasoning"),
            .init(belongsTo: ovenSection, amount: "1", measurement: .cup, name: "cheddar (shredded)"),
            .init(belongsTo: ovenSection, amount: "1", measurement: .item, name: "meat (from Meat section)"),
            .init(belongsTo: ovenSection, amount: "1", measurement: .item, name: "mashed potatoes (from Potatoes section)")
        ]
        ovenSection.steps = [
            .init(belongsTo: ovenSection, text: "Preheat the oven to 350°F and then drain the corn and green beans and spread on the bottom of an oven safe dish. Season with Lawry's"),
            .init(belongsTo: ovenSection, text: "Now add the meat and spread evenly. Do the same with the mashed potatoes and sprinkle the cheddar on top"),
            .init(belongsTo: ovenSection, text: "Put the dish in the oven and cook until the potatoes are golden and crispy on top, about 20-25 minutes. Serve with the all purpose seasoning on top")
        ]
        
        return recipe
    }()
}
