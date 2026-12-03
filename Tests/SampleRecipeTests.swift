import SwiftUI
import Testing
@testable import App

/// Checks every sample recipe against the house style, using the same word grouping and ingredient lookup
/// the recipe screen uses, so a failure here means something a user would actually see.
@MainActor
@Suite("Sample recipes")
struct SampleRecipeTests {
    private func label(_ recipe: Recipe, _ section: Recipe.Section) -> String {
        section.name.isEmpty ? recipe.name : "\(recipe.name) › \(section.name)"
    }

    @Test("Tapping an orange word shows exactly one ingredient")
    func orangeWordsAreUnambiguous() {
        for recipe in Recipe.samples {
            for section in recipe.sections {
                for step in section.steps {
                    for group in step.getWordsWithAttributes() where group.color == .accent {
                        let phrase = group.words.joined(separator: " ")
                        let matches = section.getIngredients(for: phrase).map(\.name)
                        #expect(matches.count == 1, "\(label(recipe, section)): \"\(phrase)\" shows \(matches) in: \(step.text)")
                    }
                }
            }
        }
    }

    @Test("Every ingredient is mentioned in a step")
    func everyIngredientIsMentioned() {
        for recipe in Recipe.samples {
            for section in recipe.sections {
                let mentioned = Set(section.steps.flatMap(\.mentionedIngredients).map(\.id))
                for ingredient in section.ingredients {
                    #expect(mentioned.contains(ingredient.id), "\(label(recipe, section)): \"\(ingredient.name)\" is never mentioned")
                }
            }
        }
    }

    @Test("Steps follow the writing style")
    func stepsFollowStyle() {
        for recipe in Recipe.samples {
            for section in recipe.sections {
                for step in section.steps {
                    let text = step.text
                    let where_ = "\(label(recipe, section)): \(text)"

                    #expect(!text.hasSuffix("."), "Trailing period — \(where_)")
                    #expect(!text.contains("–"), "Use a plain dash for ranges — \(where_)")
                    #expect(text.range(of: #"\d+ to \d+ (second|minute|hour)"#, options: .regularExpression) == nil, "Write time ranges as \"1-2 minutes\" — \(where_)")
                    #expect(text.range(of: "degrees", options: .caseInsensitive) == nil, "Write temperatures as \"400°F\" — \(where_)")

                    // A time word without a number (e.g. "second" used as an ordinal) turns blue but can't start a timer.
                    for group in step.getWordsWithAttributes() where group.color == .blue {
                        #expect(group.durations != nil, "\"\(group.words.joined(separator: " "))\" looks like a timer but has no number — \(where_)")
                    }
                }
            }
        }
    }

    @Test("Recipe details are filled in")
    func detailsAreFilledIn() {
        for recipe in Recipe.samples {
            #expect(recipe.photo != nil, "\(recipe.name): missing photo")
            #expect(recipe.prepTimeInMinutes + recipe.cookTimeInMinutes > 0, "\(recipe.name): missing prep/cook time")
            #expect((1 ... 2).contains(recipe.customTags.count), "\(recipe.name): should have 1-2 custom tags")
            #expect(!recipe.notes.isEmpty, "\(recipe.name): missing notes")
            #expect(!recipe.notes.hasSuffix("."), "\(recipe.name): notes end with a period")
            #expect(!recipe.sections.isEmpty, "\(recipe.name): no sections")
        }
    }
}
