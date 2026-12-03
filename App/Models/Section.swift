import SwiftData
import SwiftUI

extension Recipe {
    @Model class Section: Identifiable {
        var id = UUID()
        var name: String = ""
        @Relationship(deleteRule: .cascade, inverse: \Ingredient.belongsTo) private var persistedIngredients: [Ingredient]? = []
        @Relationship(deleteRule: .cascade, inverse: \Step.belongsTo) private var persistedSteps: [Step]? = []
        var belongsTo: Recipe?
        var createdDate: Date = Date.now
        @Transient var ingredients: [Ingredient] {
            get {
                self.persistedIngredients?.sorted {
                    $0.order != $1.order ? $0.order < $1.order : $0.createdDate < $1.createdDate
                } ?? []
            }
            set {
                for (index, ingredient) in newValue.enumerated() {
                    ingredient.order = index
                }
                self.persistedIngredients = newValue
            }
        }

        @Transient var steps: [Step] {
            get {
                self.persistedSteps?.sorted {
                    $0.order != $1.order ? $0.order < $1.order : $0.createdDate < $1.createdDate
                } ?? []
            }
            set {
                for (index, step) in newValue.enumerated() {
                    step.order = index
                }
                self.persistedSteps = newValue
            }
        }
        
        init(belongsTo: Recipe) {
            self.belongsTo = belongsTo
        }
        
        /// The name a timer started from one of this section's steps goes by, e.g. "Sauce · Step 2".
        func timerName(forStepAt index: Int) -> String {
            let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
            return trimmedName.isEmpty ? "Step \(index + 1)" : "\(trimmedName) · Step \(index + 1)"
        }

        func getIngredients(for word: String) -> [Ingredient] {
            // Prefer ingredients whose full name matches the tapped word/phrase exactly (e.g. "chicken",
            // or "chicken stock" once its words are grouped together) over ones where it's just one
            // component of a longer name. This has to be checked against every ingredient, not just
            // ones already found via `contains(word:)`, since that only matches single words and would
            // never find a multi-word phrase like "chicken stock" in the first place.
            let exactMatches = ingredients.filter { $0.isExactMatch(for: word) }

            if !exactMatches.isEmpty {
                return exactMatches
            }

            return ingredients.filter { $0.contains(word: word) }
        }
    }
}
