//
//  ContentView.swift
//  swiftui-document-texteditor-save-coalescing
//
//  Created by Scott Matthewman on 18/12/2026.
//

import SwiftUI

struct ContentView: View {
    @Bindable var document: swiftui_document_texteditor_save_coalescingDocument

    // The template's `onChange` undo registration is removed. `TextEditor`
    // registers its own undo, and the template's code gives incorrect undo
    // (FB26036323).
    var body: some View {
        TextEditor(text: $document.text)
            .font(.system(size: 16, weight: .regular, design: .monospaced))
    }
}

#Preview {
    ContentView(document: swiftui_document_texteditor_save_coalescingDocument())
}
