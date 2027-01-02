/*
 * @file MICursor.swift
 * @description Define MICursor class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import MultiGraphicsKit
import MultiDataKit
import Foundation

public class MICursor
{
        private let WAIT_COUNT  = 30

        private var mEnable:            Bool
        private var mIsHilighted:       Bool
        private var mActiveCount:       Int

        public init() {
                mEnable                 = false
                mIsHilighted            = false
                mActiveCount            = 0
        }

        public var enable: Bool {
                get     { return mEnable }
                set(en) { mEnable = en    }
        }

        public func set(position pos: MICursorPosition, in console: MIConsoleText) {
                if mEnable {
                        if mActiveCount >= WAIT_COUNT {
                                mIsHilighted =  !mIsHilighted
                                mActiveCount = 0
                        } else {
                                mActiveCount += 1
                        }
                        if mIsHilighted {
                                let c   = console.get(x: pos.x, y: pos.y)
                                //NSLog("put \(pos.x) \(pos.y) \"\(c.character.character)\"")
                                console.put(x: pos.x, y: pos.y, character: reverce(char: c))
                        }
                } else {
                        mIsHilighted    = false
                        mActiveCount    = 0
                }
        }

        private func reverce(char c: MIConsoleCharacter) -> MIConsoleCharacter {
                let col  = c.color
                //let rcol = MGFontColor(foregroundColor: col.backgroundColor, backgroundColor: col.foregroundColor)
                let rcol = MGFontColor(foregroundColor: col.backgroundColor, backgroundColor: MGColor.blue.rgba)
                return MIConsoleCharacter(character: c.character.character, color: rcol)
        }
}
