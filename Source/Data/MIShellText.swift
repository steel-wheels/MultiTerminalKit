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
        public struct LinePosition {
                public var startLine            : Int
                public var lineCount            : Int
                public init(startLine start: Int, lineCount cnt: Int) {
                        self.startLine          = start
                        self.lineCount          = cnt
                }
        }

        private var mLine:              Array<MIConsoleCharacter>
        private var mStartLine:         Int

        public init(line: Array<MIConsoleCharacter>) {
                self.mLine              = line
                self.mStartLine         = 0
        }

        public var startLine: Int {
                get       { return mStartLine }
                set(line) { mStartLine = line }
        }

        private func lineCount(width: Int) -> Int {
                return (mLine.count + width - 1) / width
        }

        public func linePosition(width: Int) -> LinePosition {
                let linecount = lineCount(width: width)
                return LinePosition(startLine: mStartLine, lineCount: linecount)
        }

        public func insert(characters str: Array<MIConsoleCharacter>, at pos: Int, color col: MGFontColor) {
                if pos < mLine.count {
                        mLine.insert(contentsOf: str, at: pos)
                } else if pos == mLine.count {
                        mLine.append(contentsOf: str)
                } else {
                        NSLog("[Error] \(#file) Failed to insert: \(pos) != \(mLine.count)")
                }
        }

        public func devide(by size: Int) -> Array<Array<MIConsoleCharacter>> {
                return mLine.chunked(by: size)
        }
}

public class MIShelllText: MITerminalText
{
        public struct TextPosition {
                public var lineIndex            : Int
                public var startLine            : Int
                public var lineCount            : Int

                public init(lineIndex: Int, startLine: Int, lineCount: Int){
                        self.lineIndex       = lineIndex
                        self.startLine       = startLine
                        self.lineCount       = lineCount
                }
        }

        enum Alignment {
                case alignToBottom
        }

        private var mAlignment:                 Alignment
        private var mFontColor:                 MGFontColor
        private var mLines:                     Array<MIShellLine>
        private var mVisibleWidth:              Int
        private var mVisibleHeight:             Int
        private var mVisiblePosition:           TextPosition

        public init(){
                mAlignment              = .alignToBottom
                mFontColor              = MGFontColor.defaultColor
                mLines                  = []
                mVisibleWidth           = 1
                mVisibleHeight          = 1
                mVisiblePosition        = TextPosition(lineIndex: 0, startLine: 0, lineCount: 0)
        }

        public var fontColor: MGFontColor {
                get      { return mFontColor }
                set(col) { mFontColor = col }
        }

        public var visibleCursorPosition: MICursorPosition { get {
                return MICursorPosition(x: 0, y: 0)
        }}

        public func resize(width newwidth: Int, height newheight: Int) {
                mVisibleWidth   = newwidth
                mVisibleHeight  = newheight
                var topline = 0
                for i in 0..<mLines.count {
                        let line = mLines[i]
                        line.startLine = topline
                        let pos  = line.linePosition(width: mVisibleWidth)
                        topline += pos.lineCount
                }
                mVisiblePosition = visibleTextPosition()
        }

        public func put(string str: String) {
                var chars: Array<MIConsoleCharacter> = []
                for c in str {
                        if c.isNewline {
                                if chars.count > 0 {
                                        appendLine(characters: chars)
                                }
                                chars = []
                        } else {
                                chars.append(MIConsoleCharacter(character: c, color: mFontColor))
                        }
                }
                if chars.count > 0 {
                        appendLine(characters: chars)
                }
                mVisiblePosition = visibleTextPosition()
        }

        private func appendLine(characters chars: Array<MIConsoleCharacter>) {
                let topnum: Int
                if let last = mLines.last {
                        let pos = last.linePosition(width: mVisibleWidth)
                        topnum = pos.startLine + pos.lineCount
                } else {
                        topnum = 0
                }
                let newline = MIShellLine(line: chars)
                newline.startLine = topnum
                mLines.append(newline)
        }

        private func visibleTextPosition() -> TextPosition {
                var resultpos: TextPosition = TextPosition(lineIndex: 0, startLine: 0, lineCount: 0)
                switch mAlignment {
                case .alignToBottom:
                        var height: Int = mVisibleHeight
                        for i in (0..<mLines.count).reversed() {
                                let line = mLines[i]
                                let pos  = line.linePosition(width: mVisibleWidth)
                                if height >= pos.lineCount {
                                        height -= pos.lineCount
                                } else {
                                        resultpos = TextPosition(lineIndex: i, startLine: pos.startLine, lineCount: pos.lineCount)
                                        break
                                }
                        }
                }
                return resultpos
        }

        public func flush(to console: MIConsoleText) {
        }
}


