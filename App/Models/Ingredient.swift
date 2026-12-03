import SwiftData
import SwiftUI

@Model class Ingredient: Identifiable {
    var id = UUID()
    var amount: String = ""
    var measurement: Measurement = Measurement.item
    var persistedName: String = ""
    var subtext: String = ""
    var createdDate: Date = Date.now
    var order: Int = 0
    var belongsTo: Recipe.Section?
    
    var name: String {
        get {
            persistedName
        }
        set {
            let firstIndexOfParenthesis = newValue.firstIndex(of: "(")
            if let firstIndexOfParenthesis {
                persistedName = String(newValue[...newValue.index(before: firstIndexOfParenthesis)]).trimmingCharacters(in: .whitespacesAndNewlines)
                
                subtext = String(newValue[firstIndexOfParenthesis...]).trimmingCharacters(in: .whitespacesAndNewlines)
            } else {
                persistedName = newValue
            }
        }
    }
    
    init(belongsTo: Recipe.Section, amount: String, measurement: Measurement, name: String) {
        self.amount = amount
        self.measurement = measurement
        self.name = name
        self.belongsTo = belongsTo
    }
    
    init(belongsTo: Recipe.Section) {
        self.belongsTo = belongsTo
    }
    
    private static func normalize(_ text: some StringProtocol) -> String {
        text.lowercased().trimmingCharacters(in: .punctuationCharacters)
    }

    /// This ingredient's name split into words. A caller matching against many word positions in a
    /// loop (e.g. scanning a whole step) should compute this once and pass it to `contains(word:tokens:)`
    /// / `matchLength(in:at:tokens:)` instead of letting each call re-split `name` from scratch.
    var nameTokens: [Substring] {
        self.name.split(separator: " ")
    }

    func contains(word: String, tokens: [Substring]? = nil) -> Bool {
        let target = Self.normalize(word)
        return (tokens ?? nameTokens).contains { Self.normalize($0) == target }
    }

    /// Returns how many consecutive words in `words`, starting at `index`, spell out this ingredient's
    /// full name (compared word by word, case-insensitive, ignoring surrounding punctuation).
    /// Returns 0 if the full name doesn't match starting there.
    func matchLength(in words: [Substring], at index: Int, tokens: [Substring]? = nil) -> Int {
        let tokens = tokens ?? nameTokens
        guard !tokens.isEmpty, index + tokens.count <= words.count else { return 0 }

        for (offset, token) in tokens.enumerated() {
            if Self.normalize(token) != Self.normalize(words[index + offset]) {
                return 0
            }
        }

        return tokens.count
    }

    /// Whether `phrase` (one or more space-separated words) spells out this ingredient's full name,
    /// with nothing left over.
    func isExactMatch(for phrase: String) -> Bool {
        let words = phrase.split(separator: " ")
        return !words.isEmpty && matchLength(in: words, at: 0) == words.count
    }

    /// The amount text, unit and plurality to show for this ingredient once `display`'s scaling and
    /// unit conversion are applied. Amounts that can't be parsed as numbers are shown unchanged.
    func displayedAmount(for display: IngredientDisplay) -> (amount: String, measurement: Measurement, isPlural: Bool) {
        guard let quantity = Quantity(amount) else {
            return (amount, measurement, amount != "1")
        }

        if display.isIdentity {
            return (amount, measurement, quantity.isPlural)
        }

        var result = quantity.scaled(by: display.scale)
        var unit = measurement
        var asFractions = !Quantity.usesDecimals(amount)

        if let (converted, convertedUnit) = measurement.convert(result, to: display.units) {
            result = converted
            unit = convertedUnit
            asFractions = display.units == .us
        }

        return (result.formatted(asFractions: asFractions), unit, result.isPlural)
    }

    @MainActor func makeAttributedString(display: IngredientDisplay = IngredientDisplay()) -> AttributedString {
        let (amount, measurement, isPlural) = displayedAmount(for: display)

        var result = AttributedString("")
        for (index, token) in amount.split(separator: " ").enumerated() {
            var piece = AttributedString((index == 0 ? "" : " ") + token)
            if token.contains("/") {
                piece.font = Font(UIFont.fractionFont(ofSize: UIFont.systemFontSize) as CTFont)
            }
            result += piece
        }

        result.foregroundColor = .accent

        if measurement != .item {
            var measurementText = AttributedString(" " + (isPlural ? measurement.pluralValue : measurement.shortValue))
            measurementText.foregroundColor = .accent
            result += measurementText
        }

        result += AttributedString(" " + self.name)

        var subText = AttributedString(" " + self.subtext)
        subText.foregroundColor = .gray
        result += subText

        return result
    }

    nonisolated enum Measurement: String, Codable, CaseIterable {
        case item = "Item"
        case tablespoon = "Tablespoon"
        case teaspoon = "Teaspoon"
        case cup = "Cup"
        case mill = "Mill"
        case gram = "Gram"
        case kilogram = "Kilogram"
        case pound = "Pound"
        case ounce = "Ounce"
        case fluidOunce = "Fluid Ounce"
        case litre = "Litre"
        case deciliter = "Deciliter"
        case centiliter = "Centiliter"
        case bottle = "Bottle"
        case pinch = "Pinch"
        case can = "Can"
        case bunch = "Bunch"
        case box = "Box"
        case packet = "Packet"
        
        var shortValue: String {
            switch self {
            case .item:
                ""
            case .tablespoon:
                "Tbsp"
            case .teaspoon:
                "tsp"
            case .cup:
                "cup"
            case .mill:
                "ml"
            case .gram:
                "g"
            case .kilogram:
                "kg"
            case .pound:
                "lb"
            case .ounce:
                "oz"
            case .fluidOunce:
                "fl oz"
            case .litre:
                "litre"
            case .deciliter:
                "dl"
            case .centiliter:
                "cl"
            case .bottle:
                "bottle"
            case .pinch:
                "pinch"
            case .can:
                "can"
            case .bunch:
                "bunch"
            case .box:
                "box"
            case .packet:
                "packet"
            }
        }
        
        var pluralValue: String {
            switch self {
            case .bottle,
                 .box,
                 .bunch,
                 .can,
                 .cup,
                 .litre,
                 .mill,
                 .packet,
                 .pinch:
                shortValue + "s"
            case .centiliter,
                 .deciliter,
                 .fluidOunce,
                 .gram,
                 .item,
                 .kilogram,
                 .ounce,
                 .pound,
                 .tablespoon,
                 .teaspoon:
                shortValue
            }
        }
    }
}
