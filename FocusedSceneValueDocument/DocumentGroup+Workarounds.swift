//
//  DocumentGroup+Workarounds.swift
//  FocusedSceneValueDocument
//
//  Created by Phil Zakharchenko on 9/5/25.
//

#if canImport(UIKit)

import SwiftUI

extension View {
    func documentGroupSceneFocusBinding<T: AnyObject>(
        _ document: T,
        keyPath: ReferenceWritableKeyPath<ActiveScene, T?>
    ) -> some View {
        ModifiedContent(content: self, modifier: DocumentGroupFocusWorkaround(document: document, keyPath: keyPath))
    }
}

struct DocumentGroupFocusWorkaround<T: AnyObject>: ViewModifier {
    let document: T
    let keyPath: ReferenceWritableKeyPath<ActiveScene, T?>
    
    @Environment(\.scenePhase) private var scenePhase
    
    func body(content: Content) -> some View {
        content
            .onChange(of: scenePhase) { _, newValue in scenePhaseDidChange(to: newValue) }
            .onAppear { scenePhaseDidChange(to: .active) }
            .onDisappear { scenePhaseDidChange(to: .background) }
    }
    
    private func scenePhaseDidChange(to scenePhase: ScenePhase) {
        let isActive = scenePhase == .active
        if isActive {
            ActiveScene.shared[keyPath: keyPath] = document
        } else if ActiveScene.shared[keyPath: keyPath] === document {
            ActiveScene.shared[keyPath: keyPath] = nil
        }
    }
}

@Observable @MainActor
final class ActiveScene {
    static let shared = ActiveScene()
}

#endif

// Add the fields you're interested in propagating as instance properties on ActiveScene.
// Then, in the root view of your Scene, use:
// var body: some View {
// platformView
// #if canImport(UIKit)
//     .documentGroupSceneFocusBinding(state, keyPath: \.documentState)
// #endif
// }
//
// Adopt in your Commands implementation:
// struct EditingCommands: Commands {
// #if canImport(UIKit)
//     private var state: DocumentState? {
//         ActiveScene.shared.documentState
//     }
// #else
//     @FocusedValue(DocumentState.self) private var state
// #endif
//
//     var body: some Commands {
//         // …
//     }
// }

