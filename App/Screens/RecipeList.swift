import SwiftData
import SwiftUI

struct RecipeList: View {
    @Environment(\.modelContext) private var modelContext
    
    let recipes: [Recipe]
    let searchText: String

    @State private var recipeToView: RecipeSelection?
    @State private var selectedTags: Set<String> = []
    @State private var collection = Collection.mine
    @Namespace private var namespace

    private let samples = Recipe.samples

    private enum Collection: String, CaseIterable, Identifiable {
        case mine = "My Recipes"
        case samples = "Samples"

        var id: Self { self }
    }

    /// The recipes in whichever tab is selected.
    private var collectionRecipes: [Recipe] {
        collection == .mine ? recipes : samples
    }

    /// Recipes matching the search text and carrying every selected tag.
    private func filtered(_ recipes: [Recipe]) -> [Recipe] {
        recipes.filter { recipe in
            recipe.matches(search: searchText) && selectedTags.isSubset(of: recipe.tagNames)
        }
    }

    /// Every tag used in the selected tab, for the filter chips.
    private var availableTags: [String] {
        Set(collectionRecipes.flatMap(\.tagNames))
            .sorted { $0.localizedStandardCompare($1) == .orderedAscending }
    }

    var body: some View {
        let shown = filtered(collectionRecipes)

        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Picker("Collection", selection: $collection) {
                    ForEach(Collection.allCases) { collection in
                        Text(collection.rawValue)
                            .tag(collection)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                tagFilters

                if collection == .mine, recipes.isEmpty {
                    emptyState
                } else if shown.isEmpty {
                    ContentUnavailableView {
                        Label("No Matching Recipes", systemImage: "magnifyingglass")
                    } description: {
                        Text("Try a different search or fewer tags.")
                    }
                    .padding(.top, 40)
                } else {
                    recipeGrid(shown, canEdit: collection == .mine)
                }
            }
            .padding(.vertical)
            .animation(.default, value: selectedTags)
            .animation(.default, value: collection)
        }
        .onChange(of: collection) {
            // Drop tag filters the other tab doesn't use, so switching never lands on an empty list.
            selectedTags.formIntersection(availableTags)
        }
        .fullScreenCover(item: $recipeToView) { selection in
            NavigationStack {
                ViewRecipe(recipe: selection.recipe)
            }
            .environment(\.canEdit, selection.canEdit)
            .navigationTransition(.zoom(sourceID: selection.recipe.id, in: namespace))
        }
    }

    @ViewBuilder private var tagFilters: some View {
        // Selected tags lead the row so they're never scrolled out of sight.
        let tags = availableTags.filter(selectedTags.contains) + availableTags.filter { !selectedTags.contains($0) }
        if !tags.isEmpty {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(tags, id: \.self) { tag in
                        tagChip(tag)
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    /// A tag filter toggle: plain glass when off, solid accent-filled glass when on.
    @ViewBuilder private func tagChip(_ tag: String) -> some View {
        let toggle = {
            if selectedTags.contains(tag) {
                selectedTags.remove(tag)
            } else {
                selectedTags.insert(tag)
            }
        }

        if selectedTags.contains(tag) {
            Button(action: toggle) {
                Label(tag, systemImage: "checkmark")
                    .fontWeight(.semibold)
            }
            .buttonStyle(.glassProminent)
            .tint(.accent)
        } else {
            Button(tag, action: toggle)
                .buttonStyle(.glass)
                .foregroundStyle(.primary)
        }
    }

    private var emptyState: some View {
        ContentUnavailableView {
            Label("No Recipes Yet", systemImage: "fork.knife")
        } description: {
            Text("Recipes you add will show up here. Tap the pencil icon to create your first one, or start from a sample.")
        } actions: {
            Button("Browse Samples") {
                collection = .samples
            }
            .buttonStyle(.glass)
        }
        .padding(.horizontal)
        .padding(.top, 40)
    }

    private func recipeGrid(_ recipes: [Recipe], canEdit: Bool) -> some View {
        HFlow(spacing: .init(width: 20, height: 20)) {
            ForEach(recipes, id: \.id) { recipe in
                RecipeLink(recipe: recipe, namespace: namespace) { recipe in
                    recipeToView = RecipeSelection(recipe: recipe, canEdit: canEdit)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal)
        .environment(\.canEdit, canEdit)
    }
}

/// A recipe selected for full-screen viewing, paired with whether it came from a list the user is
/// allowed to edit — carried alongside the recipe so the presented screen doesn't have to re-derive it.
private struct RecipeSelection: Identifiable {
    let recipe: Recipe
    let canEdit: Bool
    var id: Recipe.ID { recipe.id }
}

private struct RecipeLink: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.canEdit) private var canEdit
    
    let recipe: Recipe
    let namespace: Namespace.ID
    let onSelect: (Recipe) -> Void
    
    var body: some View {
        Button {
            onSelect(recipe)
        } label: {
            RoundedRectangle(cornerRadius: 20)
                .foregroundStyle(.accent.gradient.opacity(0.5))
                .overlay {
                    RecipePhoto(recipe: recipe, placeholder: .icon)
                }
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .overlay {
                    Text(recipe.name)
                        .font(.caption)
                        .multilineTextAlignment(.center)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 10))
                        .frame(maxHeight: .infinity, alignment: .bottom)
                        .padding(.horizontal)
                        .padding(.bottom)
                }
                .matchedTransitionSource(id: recipe.id, in: namespace)
                .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 20))
                .containerRelativeFrame(.horizontal) { length, _ in
                    length / 2 - 40
                }
                .containerRelativeFrame(.vertical) { _, _ in
                    200
                }
                .contextMenu {
                    contextMenuButtons
                }
        }
        .buttonStyle(.plain)
    }
    
    @ViewBuilder private var contextMenuButtons: some View {
        if canEdit {
            Button {
                modelContext.insert(recipe.duplicated(name: "\(recipe.name) Copy"))
                try? modelContext.save()
            } label: {
                Label("Duplicate", systemImage: "plus.square.on.square")
            }

            Button(role: .destructive) {
                modelContext.delete(recipe)
                try? modelContext.save()
            } label: {
                Label("Delete", systemImage: "trash")
            }
        } else {
            // Samples can't be edited, but a copy in My Recipes can.
            Button {
                modelContext.insert(recipe.duplicated())
                try? modelContext.save()
            } label: {
                Label("Add to My Recipes", systemImage: "plus")
            }
        }
    }
}

#Preview {
    let container = ModelContainer.previewContainer
    
    return NavigationStack {
        Dashboard()
    }
    .modelContainer(container)
}
