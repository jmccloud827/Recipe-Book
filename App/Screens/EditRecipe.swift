import SwiftData
import SwiftUI

struct EditRecipe: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @Bindable var recipe: Recipe
    
    @State private var showConfirmationDialog = false

    var body: some View {
        Form {
            nameAndTagsSection
            
            servingsAndCookTimeSection
                
            imageSection
                
            ForEach(recipe.sections, id: \.id) { section in
                EditableSection(recipe: recipe, section: section)
            }

            Section {
                Button("Add Section", systemImage: "plus") {
                    recipe.sections.append(.init(belongsTo: recipe))
                }
            }

            Section("Notes") {
                TextField("Substitutions, tweaks, how it went…", text: $recipe.notes, axis: .vertical)
                    .lineLimit(3...)
            }
        }
        .toolbar {
            EditButton()
        }
        .toolbar {
            ToolbarItem(placement: .automatic) {
                Button("Done", systemImage: "checkmark", role: .confirm) {
                    try? modelContext.save()

                    dismiss()
                }
            }
            .visibilityPriority(.high)
            
            ToolbarItem(placement: .navigation) {
                Button("Cancel", systemImage: "xmark") {
                    showConfirmationDialog = true
                }
                .confirmationDialog("Are you sure you want leave without saving?", isPresented: $showConfirmationDialog, titleVisibility: .visible) {
                    Button("Discard Changes?", role: .destructive) {
                        modelContext.rollback()
                        dismiss()
                    }
                        
                    Button("Keep Editing", role: .cancel) {}
                }
            }
        }
        .interactiveDismissDisabled()
        .navigationBarBackButtonHidden()
        .navigationTitle(recipe.name)
    }
    
    private var nameAndTagsSection: some View {
        Section {
            TextInputField(text: recipe.name, label: "Name") { recipe.name = $0 }
            
            NavigationLink {
                TagEditor(recipe: recipe)
            } label: {
                LabeledContent("Tags") {
                    Text("\(recipe.tagNames.count) added")
                }
            }
        }
    }
    
    private var servingsAndCookTimeSection: some View {
        Section {
            Picker("Servings", selection: $recipe.servings) {
                ForEach(1 ... 100, id: \.self) { number in
                    Text("\(number)")
                }
            }
            
            Picker("Prep Time", selection: $recipe.prepTimeInMinutes) {
                ForEach(0 ... 200, id: \.self) { number in
                    Text("\(number) min")
                }
            }

            Picker("Cook Time", selection: $recipe.cookTimeInMinutes) {
                ForEach(0 ... 200, id: \.self) { number in
                    Text("\(number) min")
                }
            }
        }
    }
    
    private var imageSection: some View {
        Section {
            HStack {
                Text("Photo")
                    .padding(.vertical, 5)
                
                Spacer()
                
                imagePicker
                
                if recipe.photo != nil {
                    Button(role: .destructive) {
                        withAnimation {
                            recipe.photo = nil
                        }
                    } label: {
                        Label("Remove", systemImage: "xmark")
                    }
                    .buttonStyle(.plain)
                    .labelStyle(.iconOnly)
                }
            }
        }
    }
       
    private var imagePicker: some View {
        ImagePicker(data: $recipe.photo) { show in
            if recipe.photo != nil {
                HStack {
                    RecipePhoto(recipe: recipe, contentMode: .fit, placeholder: .none)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .frame(height: 50)
                }
            } else {
                Button("Tap to add") {
                    show.wrappedValue = true
                }
                .padding(.vertical, 5)
                .buttonStyle(.borderedProminent)
            }
        }
    }
}

/// Picks the recipe's tags: the built-in ones, any custom tag used on another recipe, and new
/// custom tags typed in here.
private struct TagEditor: View {
    @Query private var allRecipes: [Recipe]

    @Bindable var recipe: Recipe

    @State private var newTagName = ""

    /// Custom tags from every saved recipe plus this one (which may not be saved yet).
    private var customTagNames: [String] {
        allRecipes.reduce(recipe.customTags) { $0.union($1.customTags) }
            .sorted { $0.localizedStandardCompare($1) == .orderedAscending }
    }

    var body: some View {
        List {
            Section {
                ForEach(Tag.allCases, id: \.self) { tag in
                    row(tag.rawValue, isSelected: recipe.tags.contains(tag)) {
                        if recipe.tags.contains(tag) {
                            recipe.tags.remove(tag)
                        } else {
                            recipe.tags.insert(tag)
                        }
                    }
                }
            }

            Section("Custom") {
                ForEach(customTagNames, id: \.self) { name in
                    row(name, isSelected: recipe.customTags.contains(name)) {
                        if recipe.customTags.contains(name) {
                            recipe.customTags.remove(name)
                        } else {
                            recipe.customTags.insert(name)
                        }
                    }
                }

                HStack {
                    TextField("New Tag", text: $newTagName)
                        .onSubmit(addNewTag)
                        .submitLabel(.done)

                    Button("Add", systemImage: "plus.circle.fill", action: addNewTag)
                        .labelStyle(.iconOnly)
                        .disabled(trimmedNewTagName.isEmpty)
                }
            }
        }
        .navigationTitle("Tags")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var trimmedNewTagName: String {
        newTagName.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func addNewTag() {
        let name = trimmedNewTagName
        guard !name.isEmpty else { return }

        withAnimation {
            // Typing a built-in tag's name selects that tag instead of making a duplicate.
            if let builtIn = Tag.allCases.first(where: { $0.rawValue.localizedCaseInsensitiveCompare(name) == .orderedSame }) {
                recipe.tags.insert(builtIn)
            } else if let existing = customTagNames.first(where: { $0.localizedCaseInsensitiveCompare(name) == .orderedSame }) {
                recipe.customTags.insert(existing)
            } else {
                recipe.customTags.insert(name)
            }
        }
        newTagName = ""
    }

    private func row(_ name: String, isSelected: Bool, toggle: @escaping () -> Void) -> some View {
        Button {
            withAnimation { toggle() }
        } label: {
            HStack {
                Text(name)

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark")
                        .foregroundStyle(.accent)
                }
            }
            .foregroundStyle(.foreground)
        }
    }
}

private struct EditableSection: View {
    let recipe: Recipe
    @Bindable var section: Recipe.Section
    
    @State private var isEditingIngredients = false
    @State private var editingIngredientIndex: Int? = nil
    
    var body: some View {
        Section {} footer: {
            let sectionNameTextField = TextField("Section name", text: $section.name)
            if let editingIngredientIndex {
                sectionNameTextField
                    .sheet(isPresented: .constant(true), onDismiss: { self.editingIngredientIndex = nil }) {
                        NavigationStack {
                            EditEditingIngredientView(ingredient: section.ingredients[editingIngredientIndex], editingIngredientIndex: self.$editingIngredientIndex)
                            .toolbar {
                                ToolbarItem {
                                    Button("Previous", systemImage: "chevron.left") {
                                        self.editingIngredientIndex! -= 1
                                    }
                                    .disabled(editingIngredientIndex <= 0)
                                }
                                
                                ToolbarItem {
                                    Button("Next", systemImage: "chevron.right") {
                                        self.editingIngredientIndex! += 1
                                    }
                                    .disabled(editingIngredientIndex >= section.ingredients.count - 1)
                                }
                                
                                ToolbarSpacer()
                                
                                ToolbarItem {
                                    Button("Add", systemImage: "plus") {
                                        section.ingredients.append(.init(belongsTo: section))
                                        self.editingIngredientIndex = section.ingredients.count - 1
                                    }
                                }
                                .visibilityPriority(.high)
                            }
                        }
                        .presentationDetents([.height(300)])
                    }
            } else {
                sectionNameTextField
            }
        }
        .listSectionMargins(.all, 0)
        .font(.title2)
        .listSectionSpacing(.default)
        
        ingredients
            .listSectionSpacing(5)
                
        steps
    }
    
    @ViewBuilder private var ingredients: some View {
        Section {
            ForEach(section.ingredients, id: \.id) { ingredient in
                makeIngredientRow(ingredient)
            }
            .onDelete { indexSet in
                for index in indexSet {
                    section.ingredients.remove(at: index)
                }
            }
            .reorderable()

            addIngredientButton
                .scrollDismissesKeyboard(.immediately)
        } header: {
            Text("Ingredients")
        }
        .reorderContainer(for: Ingredient.self) { difference in
            section.ingredients = reordered(section.ingredients, applying: difference)
        }
    }
    
    private func makeIngredientRow(_ ingredient: Ingredient) -> some View {
        HStack {
            Image(systemName: "square")
            
            Button {
                editingIngredientIndex = section.ingredients.firstIndex { $0.id == ingredient.id }
                isEditingIngredients = true
            } label: {
                Text(ingredient.makeAttributedString())
            }
            .foregroundStyle(.foreground)
        }
    }
    
    private var addIngredientButton: some View {
        Button("Add Ingredient", systemImage: "plus") {
            section.ingredients.append(.init(belongsTo: section))
        }
    }
    
    @ViewBuilder private var steps: some View {
        Section {
            ForEach(section.steps.enumerated(), id: \.element.id) { index, step in
                HStack(alignment: .top, spacing: 0) {
                    Image(systemName: "\(index + 1).circle.fill")
                        .foregroundStyle(.blue)
                        .padding(.top, 9)
                    
                    @Bindable var step = step
                        TextEditor(text: $step.attributedText)
                            .scrollBounceBehavior(.basedOnSize)
                            .scrollDismissesKeyboard(.interactively)
                    .frame(height: 100)
                }
            }
            .onDelete { indexSet in
                for index in indexSet {
                    section.steps.remove(at: index)
                }
            }
            .reorderable()

            addStepButton
        } header: {
            Text("Steps")
        }
        .reorderContainer(for: Step.self) { difference in
            section.steps = reordered(section.steps, applying: difference)
        }
    }
    
    private var addStepButton: some View {
        Button("Add Step", systemImage: "plus") {
            section.steps.append(.init(belongsTo: section))
        }
    }
}

private func reordered<Item: Identifiable>(_ items: [Item], applying difference: ReorderDifference<Item.ID, ReorderableSingleCollectionIdentifier>) -> [Item] {
    var items = items
    let movedItems = items.filter { difference.sources.contains($0.id) }
    items.removeAll { difference.sources.contains($0.id) }

    switch difference.destination.position {
    case .before(let id):
        if let index = items.firstIndex(where: { $0.id == id }) {
            items.insert(contentsOf: movedItems, at: index)
        } else {
            items.append(contentsOf: movedItems)
        }
    case .end:
        items.append(contentsOf: movedItems)
    }

    return items
}

private struct EditEditingIngredientView: View {
    @Bindable var ingredient: Ingredient
    @Binding var editingIngredientIndex: Int?
    
    var body: some View {
            Form {
                TextInputField(text: ingredient.amount, label: "Amount") { ingredient.amount = $0 }
                    
                Picker("Measurement", selection: $ingredient.measurement) {
                    ForEach(Ingredient.Measurement.allCases, id: \.hashValue) { measurement in
                        Text(measurement.rawValue)
                            .tag(measurement)
                    }
                }
                    
                TextInputField(text: ingredient.name, label: "Name") { ingredient.name = $0 }
            }
            .scrollBounceBehavior(.basedOnSize)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(ingredient.makeAttributedString())
                }
            }
            .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        EditRecipe(recipe: .palaminoSauce)
    }
}
