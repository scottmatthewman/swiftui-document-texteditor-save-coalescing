# SwiftUI Document: typing after a save does not mark a TextEditor document as edited

Apple Feedback: **FB-pending**

In a document app that uses the SwiftUI `Document` protocol and `TextEditor`, typing that continues after a save does not mark the document as edited. Autosave does not write the new text, so a quit or a crash loses it.

This project is the macOS **Document App** template from Xcode 27, with one change: the `onChange` undo registration in `ContentView.swift` is removed. `TextEditor` registers its own undo, and the template's code gives incorrect undo (FB26036323, [swiftui-document-texteditor-undo](https://github.com/scottmatthewman/swiftui-document-texteditor-undo)). The unchanged template hides this problem. Its `onChange` code registers a new undo action for each keystroke, so typing after a save still marks the document as edited. This was checked: with the template's code restored, the title shows "Edited" after step 4 below.

## Environment

- macOS 27.4
- Xcode 27.3 (27C47)
- MacOSX27.3 SDK

## Steps to reproduce

1. Build and run the app from Xcode.
2. Make a new document (⌘N), and type a line of text.
3. Save the document (⌘S).
4. Without moving the caret, type more text.
5. Wait 30 seconds.

## Expected result

The window title shows "Edited". Autosave writes the new text to the file.

## Actual result

The window title does not show "Edited". The file on disk does not contain the new text. One ⌘Z removes the text from before and after the save together.

## Cause

`NSTextView` merges a continuous run of typing into one undo action. The save marks the document as clean. The typing after the save joins the open undo action from before the save, so no new undo action is registered, and the document is not marked as edited.

Apple's documentation for [`NSTextView.breakUndoCoalescing()`](https://developer.apple.com/documentation/appkit/nstextview/breakundocoalescing()) says to call it when saving, to keep the dirty state correct. `NSDocument` does this for its own text views. SwiftUI does not do it for `TextEditor`, and an app cannot get the text view of a `TextEditor` to do it.

A text view that the app owns (an `NSViewRepresentable`) can call `breakUndoCoalescing()` from `snapshot(contentType:)`, which SwiftUI calls on the main actor at each save. This fixes the problem.
