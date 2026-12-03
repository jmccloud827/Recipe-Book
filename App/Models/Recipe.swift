import SwiftData
import SwiftUI

@Model class Recipe: Hashable, Identifiable {
    var id = UUID()
    var name: String = ""
    var servings: Int = 0
    var cookTimeInMinutes: Int = 1
    var prepTimeInMinutes: Int = 0
    var notes: String = ""
    private var persistedTags: [Tag] = []
    private var persistedCustomTags: [String] = []
    var photo: Data?
    @Relationship(deleteRule: .cascade, inverse: \Section.belongsTo) private var persistedSections: [Section]? = []
    var createdDate: Date = Date.now
    @Transient var sections: [Section] {
        get {
            self.persistedSections?.sorted { $0.createdDate < $1.createdDate } ?? []
        }
        set {
            self.persistedSections = newValue
        }
    }

    var tags: Set<Tag> {
        get {
            Set(persistedTags)
        } set {
            persistedTags = Array(newValue)
        }
    }
    
    /// Tags the user typed in themselves, on top of the built-in `Tag` cases.
    var customTags: Set<String> {
        get {
            Set(persistedCustomTags)
        } set {
            persistedCustomTags = newValue.sorted()
        }
    }

    /// Every tag on this recipe, built-in and custom, as display names in alphabetical order.
    var tagNames: [String] {
        Set(tags.map(\.rawValue)).union(customTags).sorted { $0.localizedStandardCompare($1) == .orderedAscending }
    }

    var totalTimeInMinutes: Int {
        prepTimeInMinutes + cookTimeInMinutes
    }

    /// Whether the search text appears in the recipe's name, its tags or any ingredient's name.
    func matches(search text: String) -> Bool {
        let query = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return true }

        return name.localizedStandardContains(query)
            || tagNames.contains { $0.localizedStandardContains(query) }
            || sections.contains { section in
                section.ingredients.contains { $0.name.localizedStandardContains(query) }
            }
    }

    /// A deep copy (sections, ingredients and steps included) that isn't inserted into any context yet.
    func duplicated(name: String? = nil) -> Recipe {
        let copy = Recipe()
        copy.name = name ?? self.name
        copy.servings = servings
        copy.cookTimeInMinutes = cookTimeInMinutes
        copy.prepTimeInMinutes = prepTimeInMinutes
        copy.notes = notes
        copy.tags = tags
        copy.customTags = customTags
        copy.photo = photo

        let start = Date.now
        copy.sections = sections.enumerated().map { offset, section in
            let newSection = Section(belongsTo: copy)
            newSection.name = section.name
            // Sections are ordered by creation date, so keep the copies in the same order.
            newSection.createdDate = start.addingTimeInterval(Double(offset) * 0.001)
            newSection.ingredients = section.ingredients.map { ingredient in
                let newIngredient = Ingredient(belongsTo: newSection)
                newIngredient.amount = ingredient.amount
                newIngredient.measurement = ingredient.measurement
                newIngredient.persistedName = ingredient.persistedName
                newIngredient.subtext = ingredient.subtext
                return newIngredient
            }
            newSection.steps = section.steps.map { Step(belongsTo: newSection, text: $0.text) }
            return newSection
        }

        return copy
    }

    init() {
        self.name = "New Recipe"
        self.tags = []
        self._photo = nil
        self.sections = []
        self.createdDate = Date.now
        
        sections.append(.init(belongsTo: self))
    }
    
    func getIngredientFromID(_ id: UUID) -> Ingredient? {
        for section in sections {
            for ingredient in section.ingredients {
                if ingredient.id == id {
                    return ingredient
                }
            }
        }

        return nil
    }

    /// Renders this recipe to PDF data on demand (nothing is cached to disk ahead of time).
    @MainActor func makePDFData() throws -> Data {
        try RecipePDFExporter.pdfData(for: self)
    }
    
    @MainActor static let samples = [
        palaminoSauce,
        pizzaPasta,
        chorizoSoup,
        creamyItalianSausageDitalini,
        chorizoRiceSkillet,
        shepherdsPie,
        calabrianPasta,
        mozzarellaHerbChickenAndCouscous,
        sweetSoySalmonBowl,
        rotisserieChickenNoodleSoup,
        antipastoEggRolls,
        butterscotchChipCookies,
        cowboyCookies,
        orangeChicken,
        southwestSalad,
        vegetableSoup,
        sheetPanSalmonAndAsparagus,
        chipotleBurritoBowl,
        onePanPasta,
        salsaFrescaChickenBake,
        bbqChickenSalad
    ]
}

nonisolated enum Tag: String, Sendable, Hashable, CaseIterable, Codable {
    case breakfast = "Breakfast"
    case lunch = "Lunch"
    case dinner = "Dinner"
    case appetizer = "Appetizer"
    case salad = "Salad"
    case mainDish = "Main Dish"
    case sideDish = "Side Dish"
    case bakedGoods = "Baked Goods"
    case dessert = "Dessert"
    case snack = "Snack"
    case soup = "Soup"
    case holiday = "Holiday"
    case vegetarian = "Vegetarian"
    case vegan = "Vegan"
}
