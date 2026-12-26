/*
 * @file MICursesText.swift
 * @description Define MICursesText class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import MultiDataKit
import MultiGraphicsKit
import Foundation

public class MICurseslText: MIConsoleText, MITerminalText
{
        private var mCursorPosition:    MICursorPosition
        private var mFontColor:         MGFontColor

        public override init(width: Int, height: Int) {
                mCursorPosition = MICursorPosition()
                mFontColor = MGFontColor.defaultColor
                super.init(width: width, height: height)
        }

        public var cursorPosition: MICursorPosition { get {
                return mCursorPosition
        }}

        public var fontColor: MGFontColor {
                get      { return mFontColor }
                set(col) { mFontColor = col }
        }

        public func put(string str: String) {
        }

}

