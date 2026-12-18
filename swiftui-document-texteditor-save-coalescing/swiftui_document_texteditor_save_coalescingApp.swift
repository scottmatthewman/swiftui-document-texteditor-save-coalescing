//
//  swiftui_document_texteditor_save_coalescingApp.swift
//  swiftui-document-texteditor-save-coalescing
//
//  Created by Scott Matthewman on 18/12/2026.
//

import SwiftUI

@main
struct swiftui_document_texteditor_save_coalescingApp: App {
    var body: some Scene {
        DocumentGroup { document in
            ContentView(document: document)
        } makeDocument: { configuration, context in
            swiftui_document_texteditor_save_coalescingDocument()
        }
    }
}
