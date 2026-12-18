//
//  ContentView.swift
//  swiftui-document-texteditor-save-coalescing
//
//  Created by Scott Matthewman on 18/12/2026.
//

import SwiftUI

struct ContentView: View {
    @Bindable var document: swiftui_document_texteditor_save_coalescingDocument
    @Environment(\.undoManager) private var undoManager

    var body: some View {
        TextEditor(text: $document.text)
            .onChange(of: document.text) { oldValue, _ in
                undoManager?.registerUndo(withTarget: document) { document in
                    document.text = oldValue
                }
            }
            .font(.system(size: 16, weight: .regular, design: .monospaced))
    }
}

#Preview {
    ContentView(document: swiftui_document_texteditor_save_coalescingDocument())
}
