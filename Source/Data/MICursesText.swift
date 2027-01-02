/*
 * @file MICursesText.swift
 * @description Define MICursesText class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import MultiDataKit
import MultiGraphicsKit
import Foundation

public class MICursesText: MIConsoleText, MITerminalText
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

        open override func resize(width newwidth: Int, height newheight: Int) {
                NSLog("\(#file) resize \(newwidth) x \(newheight)")
                super.resize(width: newwidth, height: newheight)
                if mCursorPosition.x > super.width - 1 {
                        mCursorPosition.x = super.width - 1
                }
                if mCursorPosition.y > super.height - 1 {
                        mCursorPosition.y = super.height - 1
                }
        }

        public func flush(to console: MIConsoleText) {
                let height = min(self.height, console.height)
                for h in 0..<height {
                        if let srcline = self.line(at: h), let dstline = console.line(at: h) {
                                dstline.put(line: srcline)
                        } else {
                                NSLog("\(#file) Can not happen")
                        }
                }
                //NSLog("src dump: \(self.toString())")
                //NSLog("dst dump: \(console.toString())")
        }

        public var visibleCursorPosition: MICursorPosition { get {
                return mCursorPosition
        }}

        public func put(string str: String) {
                for c in str {
                        if c.isNewline {
                                if !moveToNextLine() {
                                        break
                                }
                        } else {
                                let x = mCursorPosition.x
                                let y = mCursorPosition.y
                                super.put(x: x, y: y, character: c, color: mFontColor)
                                let nextx = x + 1
                                if nextx < self.width {
                                        mCursorPosition.x += 1
                                } else {
                                        if !moveToNextLine() {
                                                break
                                        }
                                }
                        }
                }
        }

        private func moveToNextLine() -> Bool {
                let nexty = mCursorPosition.y + 1
                if nexty < self.height {
                        mCursorPosition.x = 0
                        mCursorPosition.y = nexty
                        return true
                } else {
                        return false
                }
        }

}

