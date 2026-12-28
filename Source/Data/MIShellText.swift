/*
 * @file MIShellText.swift
 * @description Define MIShellText class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import MultiDataKit
import MultiGraphicsKit
import Foundation

public class MIShellLine
{
        private var mLine:              Array<MIConsoleCharacter>

        public init(){
                mLine           = []
        }

        public var width: Int { get { return mLine.count }}

        public func insert(characters str: Array<MIConsoleCharacter>, at pos: Int, color col: MGFontColor) -> Int {
                let result: Int
                if pos < mLine.count {
                        mLine.insert(contentsOf: str, at: pos)
                        result = pos + str.count
                } else if pos == mLine.count {
                        mLine.append(contentsOf: str)
                        result = pos + str.count
                } else {
                        NSLog("[Error] \(#file) Failed to insert: \(pos) != \(mLine.count)")
                        result = 0
                }
                return result
        }

        public func device(by size: Int) -> Array<Array<MIConsoleCharacter>> {
                return mLine.chunked(by: size)
        }
}

public class MIShelllText: MITerminalText
{
        private var mHorizontalCursorPosition:  Int
        private var mFontColor:                 MGFontColor

        private var mLines:             Array<MIShellLine>

        public var cursorPosition: MICursorPosition { get {
                return MICursorPosition(x: mHorizontalCursorPosition, y: mLines.count - 1)
        }}
        
        public var fontColor: MGFontColor {
                get      { return mFontColor }
                set(col) { mFontColor = col }
        }

        public init(){
                mHorizontalCursorPosition       = 0
                mFontColor                      = MGFontColor.defaultColor
                mLines                          = [ MIShellLine()]
        }

        public func resize(width newwidth: Int, height newheight: Int) {
                /* nothing have to do */
        }

        public func currentLine() -> MIShellLine {
                return mLines[mLines.count - 1] // select last line
        }

        public func put(string str: String) {
                var chars: Array<MIConsoleCharacter> = []
                for c in str {
                        if c.isNewline {
                                if chars.count > 0 {
                                        appendLine(characters: chars)
                                }
                                appendNewline()
                                chars = []
                        } else {
                                chars.append(MIConsoleCharacter(character: c, color: mFontColor))
                        }
                }
                if chars.count > 0 {
                        appendLine(characters: chars)
                }
        }

        private func appendLine(characters chars: Array<MIConsoleCharacter>) {
                let curline = currentLine()
                mHorizontalCursorPosition = curline.insert(characters: chars,
                                                           at: mHorizontalCursorPosition,
                                                           color: mFontColor)
        }

        private func appendNewline() {
                mLines.append(MIShellLine())
                mHorizontalCursorPosition = 0
        }

        public func flush(to console: MIConsoleText) {
                /* Split current text */
                let width  = console.width
                let height = console.height
                var lines: Array<Array<MIConsoleCharacter>> = []
                for i in (0..<mLines.count).reversed() {
                        // add to head
                        let sublines = mLines[i].device(by: width)
                        lines.insert(contentsOf: sublines, at: 0)
                        // check size
                        if lines.count >= height {
                                break
                        }
                }
                if lines.count > height {
                        lines.removeFirst(lines.count - height)
                }
                /* copy to buffer */
                for i in 0..<lines.count {
                        console.put(y: i, characters: lines[i])
                }
        }

        private func rowCount(of line: MIShellLine, in console: MIConsoleText) -> Int {
                let conswidth = console.width
                let linewidth = line.width
                return (conswidth + linewidth - 1) / linewidth
        }
}
