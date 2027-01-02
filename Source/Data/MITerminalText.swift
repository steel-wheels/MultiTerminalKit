/*
 * @file MITerminalText.swift
 * @description Define MITerminalText class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import MultiGraphicsKit
import MultiUIKit
import Foundation

public struct MICursorPosition {
        public var x:   Int
        public var y:   Int

        public init() {
                x = 0 ; y = 0
        }

        public init(x: Int, y: Int){
                self.x = x ; self.y = y ;
        }
}

public protocol MITerminalText
{
        /* cursor position in the screen*/
        var visibleCursorPosition: MICursorPosition { get }
        var fontColor: MGFontColor { get set }

        func resize(width newwidth:Int, height newheight: Int)
        func flush(to console: MIConsoleText)
        func put(string str: String)
}


