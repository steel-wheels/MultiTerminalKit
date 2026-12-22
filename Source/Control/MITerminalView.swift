/*
 * @file MITerminalView.swift
 * @description Define MITerminalView class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import MultiGraphicsKit
import Foundation

#if os(OSX)

open class MITerminalView: MIMetalAtlasView
{
        private var     mTerminalText: MITerminalText   = MITerminalText()

        public override func setup(frame frm: CGRect) {
                super.setup(frame: frm)
        }

        override var acceptsFirstResponder: Bool {
                return true
        }

        override func keyDown(with event: NSEvent) {
                NSLog("Key Down: \(event.keyCode)")
                if let characters = event.characters {
                    print("Characters: \(characters)")
                }
        }
}

#endif // os(OSX)

