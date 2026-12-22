/*
 * @file MITerminalView.swift
 * @description Define MITerminalView class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

#if os(OSX)

import MultiGraphicsKit
import Foundation
import AppKit

open class MITerminalView: MIMetalAtlasView
{
        private var     mTerminalText: MITerminalText   = MITerminalText()

        public override func setup(frame frm: CGRect) {
                super.setup(frame: frm)
        }

        open override var acceptsFirstResponder: Bool {
                return true
        }

        open override func keyUp(with event: NSEvent) {
                NSLog("Key Up: \(event.keyCode)")
                if let characters = event.characters {
                    print("Characters: \(characters)")
                }
        }
}

#endif // os(OSX)

