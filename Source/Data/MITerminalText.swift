/*
 * @file MITerminalText.swift
 * @description Define MITerminalText class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import MultiGraphicsKit
import MultiUIKit
import Foundation
#if os(OSX)
import AppKit
#else
import UIKit
#endif

public class MITerminalLine
{
        private let UnitLength          = 80

        private var mLine:              Array<MIConsoleCharacter>
        private var mRealLength:        Int
        private var mUnitLength:        Int

        public init(color col: MGFontColor){
                mLine           = []
                mRealLength     = 0
                mUnitLength     = UnitLength
                let space  = MIConsoleCharacter.space(color: col)
                mLine      = Array(repeating: space, count: mUnitLength)
        }

        public func append(characters c: MIConsoleCharacter, color col: MGFontColor) {
                resize(length: mRealLength + 1, color: col)
                mLine[mRealLength] = c
                mRealLength += 1
        }

        private func resize(length newlen: Int, color col: MGFontColor) {
                let nextunitlen = calcUnitLength(length: newlen > 0 ? newlen : 1)
                if mUnitLength < nextunitlen {
                        // increase the size
                        let space = MIConsoleCharacter.space(color: col)
                        let diff  = nextunitlen - mUnitLength
                        mLine.append(contentsOf: repeatElement(space, count: diff))
                } else if mUnitLength > nextunitlen {
                        // decrease the size
                        let diff = mUnitLength - nextunitlen
                        mLine.removeLast(diff)
                }
                mUnitLength = nextunitlen
        }

        private func calcUnitLength(length newlen: Int) -> Int {
                let newunits: Int = (newlen + UnitLength - 1) / UnitLength
                return newunits * UnitLength
        }
}

public class MITerminalText
{
        private var mLines:     Array<MITerminalLine>
        private var mFontColor: MGFontColor

        public init(){
                mFontColor      = MGFontColor.defaultColor
                mLines          = [ MITerminalLine(color: mFontColor )]
        }

        public func set(foregroundColor col: MIColor) {
                if let rgba = colorToRGB(color: col) {
                        mFontColor.foregroundColor = rgba
                } else {
                        NSLog("[Error] Failed to convert RBG color")
                }
        }

        public func set(backgroundColor col: MIColor) {
                if let rgba = colorToRGB(color: col) {
                        mFontColor.backgroundColor = rgba
                } else {
                        NSLog("[Error] Failed to convert RBG color")
                }
        }

        private func colorToRGB(color col: MIColor) -> SIMD4<Float>? {
                if let rgb = col.usingColorSpace(.deviceRGB) {
                        let r = Float(rgb.redComponent)
                        let g = Float(rgb.greenComponent)
                        let b = Float(rgb.blueComponent)
                        let a = Float(rgb.alphaComponent)
                        return [r, g, b, a]
                } else {
                        return nil
                }
        }
}

