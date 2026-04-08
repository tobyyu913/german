//
//  ContentView.swift
//  german
//
//  Created by Toby Yu on 07/04/2026.
//

import SwiftUI
import Translation

// MARK: - Data Model

struct WordEntry: Identifiable, Codable, Hashable {
    var id = UUID()
    var german: String
    var english: String
}

struct WordGroup: Identifiable, Codable {
    var id = UUID()
    var name: String
    var words: [WordEntry]
    var isSelected: Bool = true
}

// MARK: - Persistence

@Observable
class WordStore {
    var groups: [WordGroup] = []

    private let saveKey = "wordGroups"

    init() {
        load()
        if groups.isEmpty {
            groups = Self.defaultGroups()
        }
    }

    func save() {
        if let data = try? JSONEncoder().encode(groups) {
            UserDefaults.standard.set(data, forKey: saveKey)
        }
    }

    func load() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([WordGroup].self, from: data) {
            groups = decoded
        }
    }

    var activeWords: [WordEntry] {
        groups.filter(\.isSelected).flatMap(\.words)
    }

    static func defaultGroups() -> [WordGroup] {
        [
            WordGroup(name: "Animals", words: [
                WordEntry(german: "der Hund", english: "the dog"),
                WordEntry(german: "die Katze", english: "the cat"),
                WordEntry(german: "der Vogel", english: "the bird"),
                WordEntry(german: "der Fisch", english: "the fish"),
                WordEntry(german: "das Pferd", english: "the horse"),
                WordEntry(german: "die Kuh", english: "the cow"),
                WordEntry(german: "das Schwein", english: "the pig"),
                WordEntry(german: "das Schaf", english: "the sheep"),
                WordEntry(german: "der Bär", english: "the bear"),
                WordEntry(german: "der Wolf", english: "the wolf"),
                WordEntry(german: "der Fuchs", english: "the fox"),
                WordEntry(german: "der Hase", english: "the rabbit"),
                WordEntry(german: "die Maus", english: "the mouse"),
                WordEntry(german: "die Schlange", english: "the snake"),
                WordEntry(german: "der Elefant", english: "the elephant"),
                WordEntry(german: "der Löwe", english: "the lion"),
                WordEntry(german: "die Ente", english: "the duck"),
                WordEntry(german: "der Schmetterling", english: "the butterfly"),
                WordEntry(german: "die Biene", english: "the bee"),
                WordEntry(german: "der Adler", english: "the eagle"),
            ]),
            WordGroup(name: "Food & Drink", words: [
                WordEntry(german: "das Brot", english: "the bread"),
                WordEntry(german: "die Butter", english: "the butter"),
                WordEntry(german: "der Käse", english: "the cheese"),
                WordEntry(german: "die Milch", english: "the milk"),
                WordEntry(german: "das Wasser", english: "the water"),
                WordEntry(german: "der Kaffee", english: "the coffee"),
                WordEntry(german: "der Tee", english: "the tea"),
                WordEntry(german: "das Bier", english: "the beer"),
                WordEntry(german: "der Apfel", english: "the apple"),
                WordEntry(german: "die Banane", english: "the banana"),
                WordEntry(german: "die Kartoffel", english: "the potato"),
                WordEntry(german: "die Tomate", english: "the tomato"),
                WordEntry(german: "das Fleisch", english: "the meat"),
                WordEntry(german: "der Reis", english: "the rice"),
                WordEntry(german: "die Suppe", english: "the soup"),
                WordEntry(german: "das Ei", english: "the egg"),
                WordEntry(german: "die Schokolade", english: "the chocolate"),
                WordEntry(german: "der Kuchen", english: "the cake"),
                WordEntry(german: "die Wurst", english: "the sausage"),
                WordEntry(german: "das Eis", english: "the ice cream"),
            ]),
            WordGroup(name: "Common Verbs", words: [
                WordEntry(german: "sein", english: "to be"),
                WordEntry(german: "haben", english: "to have"),
                WordEntry(german: "machen", english: "to make/do"),
                WordEntry(german: "gehen", english: "to go"),
                WordEntry(german: "kommen", english: "to come"),
                WordEntry(german: "sehen", english: "to see"),
                WordEntry(german: "sprechen", english: "to speak"),
                WordEntry(german: "lesen", english: "to read"),
                WordEntry(german: "schreiben", english: "to write"),
                WordEntry(german: "essen", english: "to eat"),
                WordEntry(german: "trinken", english: "to drink"),
                WordEntry(german: "schlafen", english: "to sleep"),
                WordEntry(german: "lernen", english: "to learn"),
                WordEntry(german: "denken", english: "to think"),
                WordEntry(german: "kaufen", english: "to buy"),
                WordEntry(german: "helfen", english: "to help"),
                WordEntry(german: "spielen", english: "to play"),
                WordEntry(german: "fahren", english: "to drive/ride"),
                WordEntry(german: "kochen", english: "to cook"),
                WordEntry(german: "finden", english: "to find"),
            ]),
            WordGroup(name: "Greetings & Phrases", words: [
                WordEntry(german: "Hallo", english: "Hello"),
                WordEntry(german: "Guten Morgen", english: "Good morning"),
                WordEntry(german: "Guten Tag", english: "Good day"),
                WordEntry(german: "Guten Abend", english: "Good evening"),
                WordEntry(german: "Gute Nacht", english: "Good night"),
                WordEntry(german: "Auf Wiedersehen", english: "Goodbye"),
                WordEntry(german: "Tschüss", english: "Bye"),
                WordEntry(german: "Bitte", english: "Please / You're welcome"),
                WordEntry(german: "Danke", english: "Thank you"),
                WordEntry(german: "Entschuldigung", english: "Excuse me / Sorry"),
                WordEntry(german: "Ja", english: "Yes"),
                WordEntry(german: "Nein", english: "No"),
                WordEntry(german: "Wie geht es Ihnen?", english: "How are you? (formal)"),
                WordEntry(german: "Ich verstehe nicht", english: "I don't understand"),
                WordEntry(german: "Prost!", english: "Cheers!"),
            ]),
            WordGroup(name: "Colors", words: [
                WordEntry(german: "rot", english: "red"),
                WordEntry(german: "blau", english: "blue"),
                WordEntry(german: "grün", english: "green"),
                WordEntry(german: "gelb", english: "yellow"),
                WordEntry(german: "orange", english: "orange"),
                WordEntry(german: "lila", english: "purple"),
                WordEntry(german: "rosa", english: "pink"),
                WordEntry(german: "braun", english: "brown"),
                WordEntry(german: "schwarz", english: "black"),
                WordEntry(german: "weiß", english: "white"),
                WordEntry(german: "grau", english: "gray"),
            ]),
            WordGroup(name: "Family", words: [
                WordEntry(german: "die Mutter", english: "the mother"),
                WordEntry(german: "der Vater", english: "the father"),
                WordEntry(german: "die Eltern", english: "the parents"),
                WordEntry(german: "der Bruder", english: "the brother"),
                WordEntry(german: "die Schwester", english: "the sister"),
                WordEntry(german: "der Sohn", english: "the son"),
                WordEntry(german: "die Tochter", english: "the daughter"),
                WordEntry(german: "die Großmutter", english: "the grandmother"),
                WordEntry(german: "der Großvater", english: "the grandfather"),
                WordEntry(german: "das Kind", english: "the child"),
                WordEntry(german: "die Familie", english: "the family"),
            ]),
            WordGroup(name: "Numbers", words: [
                WordEntry(german: "eins", english: "one"),
                WordEntry(german: "zwei", english: "two"),
                WordEntry(german: "drei", english: "three"),
                WordEntry(german: "vier", english: "four"),
                WordEntry(german: "fünf", english: "five"),
                WordEntry(german: "sechs", english: "six"),
                WordEntry(german: "sieben", english: "seven"),
                WordEntry(german: "acht", english: "eight"),
                WordEntry(german: "neun", english: "nine"),
                WordEntry(german: "zehn", english: "ten"),
                WordEntry(german: "hundert", english: "hundred"),
                WordEntry(german: "tausend", english: "thousand"),
            ]),
            WordGroup(name: "House & Furniture", words: [
                WordEntry(german: "das Haus", english: "the house"),
                WordEntry(german: "die Wohnung", english: "the apartment"),
                WordEntry(german: "die Küche", english: "the kitchen"),
                WordEntry(german: "das Badezimmer", english: "the bathroom"),
                WordEntry(german: "das Schlafzimmer", english: "the bedroom"),
                WordEntry(german: "der Tisch", english: "the table"),
                WordEntry(german: "der Stuhl", english: "the chair"),
                WordEntry(german: "das Bett", english: "the bed"),
                WordEntry(german: "der Schrank", english: "the closet"),
                WordEntry(german: "die Tür", english: "the door"),
                WordEntry(german: "das Fenster", english: "the window"),
                WordEntry(german: "die Treppe", english: "the stairs"),
                WordEntry(german: "der Garten", english: "the garden"),
            ]),
            WordGroup(name: "Weather", words: [
                WordEntry(german: "das Wetter", english: "the weather"),
                WordEntry(german: "der Regen", english: "the rain"),
                WordEntry(german: "der Schnee", english: "the snow"),
                WordEntry(german: "der Wind", english: "the wind"),
                WordEntry(german: "die Wolke", english: "the cloud"),
                WordEntry(german: "die Sonne", english: "the sun"),
                WordEntry(german: "heiß", english: "hot"),
                WordEntry(german: "kalt", english: "cold"),
                WordEntry(german: "warm", english: "warm"),
                WordEntry(german: "sonnig", english: "sunny"),
                WordEntry(german: "regnerisch", english: "rainy"),
            ]),
            WordGroup(name: "Nature", words: [
                WordEntry(german: "der Baum", english: "the tree"),
                WordEntry(german: "die Blume", english: "the flower"),
                WordEntry(german: "der Wald", english: "the forest"),
                WordEntry(german: "der Berg", english: "the mountain"),
                WordEntry(german: "der Fluss", english: "the river"),
                WordEntry(german: "der See", english: "the lake"),
                WordEntry(german: "das Meer", english: "the sea"),
                WordEntry(german: "der Himmel", english: "the sky"),
                WordEntry(german: "der Mond", english: "the moon"),
                WordEntry(german: "der Stern", english: "the star"),
                WordEntry(german: "das Feuer", english: "the fire"),
            ]),
        ]
    }
}

// MARK: - Main View

enum SidebarItem: Hashable {
    case practice
    case quiz
    case group(Int)
}

struct ContentView: View {
    @State private var store = WordStore()
    @State private var selection: SidebarItem? = .practice

    var body: some View {
        NavigationSplitView {
            SidebarView(store: store, selection: $selection)
        } detail: {
            switch selection {
            case .practice, .none:
                PracticeView(store: store)
            case .quiz:
                QuizView(store: store)
            case .group(let index):
                if index < store.groups.count {
                    EditGroupView(store: store, groupIndex: index)
                }
            }
        }
        #if os(macOS)
        .frame(minWidth: 700, minHeight: 500)
        #endif
    }
}

// MARK: - Sidebar

struct SidebarView: View {
    @Bindable var store: WordStore
    @Binding var selection: SidebarItem?
    @State private var newGroupName = ""
    @State private var showNewGroupField = false

    var body: some View {
        List(selection: $selection) {
            Section("Practice") {
                Label {
                    let count = store.activeWords.count
                    Text("Flashcards (\(count) words)")
                } icon: {
                    Image(systemName: "shuffle")
                }
                .tag(SidebarItem.practice)

                Label("Quiz", systemImage: "questionmark.circle")
                    .tag(SidebarItem.quiz)
            }

            Section("Word Groups") {
                ForEach(Array(store.groups.enumerated()), id: \.element.id) { index, group in
                    HStack {
                        Button {
                            store.groups[index].isSelected.toggle()
                            store.save()
                        } label: {
                            Image(systemName: group.isSelected ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(group.isSelected ? .blue : .gray)
                        }
                        .buttonStyle(.plain)

                        Label {
                            HStack {
                                Text(group.name)
                                Spacer()
                                Text("\(group.words.count)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        } icon: {
                            Image(systemName: "folder")
                        }
                    }
                    .tag(SidebarItem.group(index))
                }
                .onDelete { indices in
                    store.groups.remove(atOffsets: indices)
                    store.save()
                    selection = .practice
                }
            }

            Section {
                if showNewGroupField {
                    HStack {
                        TextField("Group name", text: $newGroupName)
                            .onSubmit { addGroup() }
                        Button("Add") { addGroup() }
                            .disabled(newGroupName.isEmpty)
                    }
                } else {
                    Button {
                        showNewGroupField = true
                    } label: {
                        Label("New Group", systemImage: "plus.circle.fill")
                    }
                }
            }
        }
        .navigationTitle("German")
    }

    private func addGroup() {
        guard !newGroupName.isEmpty else { return }
        store.groups.append(WordGroup(name: newGroupName, words: []))
        store.save()
        newGroupName = ""
        showNewGroupField = false
    }
}

// MARK: - Practice View

struct PracticeView: View {
    @Bindable var store: WordStore
    @State private var currentWord: WordEntry? = nil
    @State private var currentGroupName: String? = nil
    @State private var showEnglish = false
    @State private var animateCard = false

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            // Word card
            if let word = currentWord {
                VStack(spacing: 16) {
                    if let group = currentGroupName {
                        Text(group)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundStyle(.blue)
                            .textCase(.uppercase)
                            .tracking(1.2)
                    }

                    Text(word.german)
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundStyle(.primary)
                        .multilineTextAlignment(.center)

                    if showEnglish {
                        Text(word.english)
                            .font(.system(size: 24, weight: .medium, design: .rounded))
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .transition(.opacity.combined(with: .scale))
                    } else {
                        Text("Click to reveal")
                            .font(.caption)
                            .foregroundStyle(.tertiary)
                    }
                }
                .padding(40)
                .frame(maxWidth: 500)
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(.ultraThinMaterial)
                        .shadow(color: .black.opacity(0.08), radius: 10, y: 5)
                )
                .scaleEffect(animateCard ? 1.0 : 0.8)
                .opacity(animateCard ? 1.0 : 0)
                .onTapGesture {
                    withAnimation(.spring(response: 0.3)) {
                        showEnglish.toggle()
                    }
                }
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "textformat.abc.dottedunderline")
                        .font(.system(size: 48))
                        .foregroundStyle(.tertiary)
                    Text("Click the button to start!")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            // Shuffle button
            Button {
                let words = store.activeWords
                guard !words.isEmpty else { return }
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    animateCard = false
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                    let word = words.randomElement()!
                    currentWord = word
                    currentGroupName = store.groups.first { $0.words.contains(word) }?.name
                    showEnglish = false
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                        animateCard = true
                    }
                }
            } label: {
                Image(systemName: "shuffle")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 80, height: 80)
                    .background(
                        Circle()
                            .fill(store.activeWords.isEmpty ? Color.gray.gradient : Color.blue.gradient)
                            .shadow(color: .blue.opacity(0.3), radius: 8, y: 4)
                    )
            }
            .buttonStyle(.plain)
            .disabled(store.activeWords.isEmpty)

            Spacer()
                .frame(height: 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle("Practice")
    }
}

// MARK: - Edit Group (view/add/remove words)

struct EditGroupView: View {
    @Bindable var store: WordStore
    let groupIndex: Int
    @State private var editingName: String = ""
    @State private var isEditingName = false
    @State private var newGerman = ""
    @State private var newEnglish = ""
    @State private var translationConfig: TranslationSession.Configuration?
    @State private var isTranslating = false
    @State private var translateTask: Task<Void, Never>?

    var group: WordGroup {
        store.groups[groupIndex]
    }

    var body: some View {
        List {
            // Group name
            Section("Group Name") {
                if isEditingName {
                    HStack {
                        TextField("Name", text: $editingName)
                            .onSubmit { saveName() }
                        Button("Save") { saveName() }
                            .fontWeight(.semibold)
                    }
                } else {
                    HStack {
                        Text(group.name)
                        Spacer()
                        Button("Rename") {
                            editingName = group.name
                            isEditingName = true
                        }
                        .font(.caption)
                    }
                }
            }

            // Add word inline
            Section("Add Word") {
                TextField("German (e.g. der Hund)", text: $newGerman)
                    .onChange(of: newGerman) {
                        translateTask?.cancel()
                        translateTask = Task {
                            try? await Task.sleep(for: .milliseconds(500))
                            guard !Task.isCancelled, !newGerman.isEmpty else { return }
                            triggerTranslation()
                        }
                    }

                HStack {
                    TextField("English (auto-translated)", text: $newEnglish)
                        .onSubmit { addWord() }
                    if isTranslating {
                        ProgressView()
                            .controlSize(.small)
                    }
                }

                Button {
                    addWord()
                } label: {
                    Label("Add", systemImage: "plus.circle.fill")
                }
                .disabled(newGerman.isEmpty || newEnglish.isEmpty)
            }
            .translationTask(translationConfig) { session in
                do {
                    isTranslating = true
                    let response = try await session.translate(newGerman)
                    newEnglish = response.targetText
                    isTranslating = false
                } catch {
                    isTranslating = false
                }
            }

            // Words list
            Section("Words (\(group.words.count))") {
                if group.words.isEmpty {
                    Text("No words yet. Add some above.")
                        .foregroundStyle(.secondary)
                }
                ForEach(group.words) { word in
                    VStack(alignment: .leading, spacing: 2) {
                        Text(word.german)
                            .fontWeight(.medium)
                        Text(word.english)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .onDelete { indices in
                    store.groups[groupIndex].words.remove(atOffsets: indices)
                    store.save()
                }
            }
        }
        .navigationTitle(group.name)
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }

    private func saveName() {
        store.groups[groupIndex].name = editingName.isEmpty ? "Untitled" : editingName
        store.save()
        isEditingName = false
    }

    private func triggerTranslation() {
        if translationConfig == nil {
            translationConfig = .init(source: .init(identifier: "de"), target: .init(identifier: "en"))
        } else {
            translationConfig?.invalidate()
        }
    }

    private func addWord() {
        guard !newGerman.isEmpty, !newEnglish.isEmpty else { return }
        store.groups[groupIndex].words.append(WordEntry(german: newGerman, english: newEnglish))
        store.save()
        newGerman = ""
        newEnglish = ""
    }
}

// MARK: - Quiz View

struct QuizView: View {
    @Bindable var store: WordStore
    @State private var currentWord: WordEntry? = nil
    @State private var answer = ""
    @State private var result: QuizResult? = nil
    @State private var score = 0
    @State private var total = 0
    @State private var animateCard = false

    enum QuizResult {
        case correct
        case wrong(String)
    }

    var body: some View {
        VStack(spacing: 30) {
            // Score
            HStack {
                Spacer()
                Text("\(score)/\(total)")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Capsule().fill(.gray.opacity(0.15)))
            }
            .padding(.horizontal, 30)
            .padding(.top, 10)

            Spacer()

            if let word = currentWord {
                // English prompt
                VStack(spacing: 20) {
                    Text("What is this in German?")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .textCase(.uppercase)
                        .tracking(1)

                    Text(word.english)
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                        .multilineTextAlignment(.center)
                }
                .scaleEffect(animateCard ? 1.0 : 0.8)
                .opacity(animateCard ? 1.0 : 0)

                // Answer field
                VStack(spacing: 12) {
                    TextField("Type in German...", text: $answer)
                        .textFieldStyle(.roundedBorder)
                        .font(.system(size: 20, design: .rounded))
                        .frame(maxWidth: 350)
                        .multilineTextAlignment(.center)
                        .disabled(result != nil)
                        .onSubmit { checkAnswer() }

                    if result == nil {
                        Button("Check") { checkAnswer() }
                            .buttonStyle(.borderedProminent)
                            .disabled(answer.isEmpty)
                    }
                }

                // Result feedback
                if let result {
                    VStack(spacing: 8) {
                        switch result {
                        case .correct:
                            Label("Correct!", systemImage: "checkmark.circle.fill")
                                .font(.title2.bold())
                                .foregroundStyle(.green)
                        case .wrong(let correctAnswer):
                            VStack(spacing: 6) {
                                Label("Not quite", systemImage: "xmark.circle.fill")
                                    .font(.title2.bold())
                                    .foregroundStyle(.red)
                                Text("Correct answer: **\(correctAnswer)**")
                                    .font(.body)
                            }
                        }

                        Button("Next Word") { nextWord() }
                            .buttonStyle(.borderedProminent)
                            .padding(.top, 8)
                    }
                    .transition(.opacity.combined(with: .scale))
                }
            } else {
                VStack(spacing: 16) {
                    Image(systemName: "questionmark.circle")
                        .font(.system(size: 48))
                        .foregroundStyle(.tertiary)
                    if store.activeWords.isEmpty {
                        Text("No words selected. Enable some groups in the sidebar.")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    } else {
                        Text("Ready to quiz?")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                        Button("Start Quiz") { nextWord() }
                            .buttonStyle(.borderedProminent)
                    }
                }
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle("Quiz")
    }

    private func checkAnswer() {
        guard let word = currentWord else { return }
        total += 1
        let trimmed = answer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let correct = word.german.lowercased()
        // Accept answer with or without article
        let correctNoArticle = correct
            .replacingOccurrences(of: "der ", with: "")
            .replacingOccurrences(of: "die ", with: "")
            .replacingOccurrences(of: "das ", with: "")

        if trimmed == correct || trimmed == correctNoArticle {
            score += 1
            withAnimation(.spring(response: 0.3)) {
                result = .correct
            }
        } else {
            withAnimation(.spring(response: 0.3)) {
                result = .wrong(word.german)
            }
        }
    }

    private func nextWord() {
        let words = store.activeWords
        guard !words.isEmpty else { return }
        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
            animateCard = false
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            currentWord = words.randomElement()
            answer = ""
            result = nil
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                animateCard = true
            }
        }
    }
}

#Preview {
    ContentView()
}
