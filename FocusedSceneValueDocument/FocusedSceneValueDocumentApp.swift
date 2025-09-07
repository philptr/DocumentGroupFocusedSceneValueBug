//
//  FocusedSceneValueDocumentApp.swift
//  FocusedSceneValueDocument
//
//  Created by Phil Zakharchenko on 9/5/25.
//

import SwiftUI

@main
struct FocusedSceneValueDocumentApp: App {
    var body: some Scene {
        DocumentGroup(newDocument: FocusedSceneValueDocumentDocument()) { file in
            DocumentContentView(document: file.$document)
        }
        .commands {
            EditingCommands()
        }
        
        // Comment the above and uncomment the following to verify the behavior for WindowGroups.
//        WindowGroup {
//            WindowContentView()
//        }
//        .commands {
//            EditingCommands()
//        }
    }
}

struct DocumentContentView: View {
    @State private var sceneState = FocusedSceneState()
    @Binding var document: FocusedSceneValueDocumentDocument

    var body: some View {
        TextEditor(text: $document.text)
            .focusedSceneValue(sceneState)
    }
}

struct WindowContentView: View {
    @State private var sceneState = FocusedSceneState()
    @State private var text: String = ""

    var body: some View {
        TextEditor(text: $text)
            .focusedSceneValue(sceneState)
    }
}

@Observable
final class FocusedSceneState {
    var id = UUID()
}

struct EditingCommands: Commands {
    @FocusedValue(FocusedSceneState.self) private var state
    
    var body: some Commands {
        CommandGroup(after: .textEditing) {
            Button("Custom Command") {
                print(state?.id ?? "No State!")
            }
            .disabled(state == nil)
        }
    }
}
