/*
 * @file MITerminalView.swift
 * @description Define MITerminalView class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

#if os(OSX)

import MultiGraphicsKit
import MultiDataKit
import MetalKit
import Foundation
import AppKit

open class MITerminalView: MIMetalAtlasView
{
        private var mInputReaderFileHandle     = FileHandle.standardInput
        private var mErrorReaderFileHandle     = FileHandle.standardInput
        private var mOutputWriterFileHandle    = FileHandle.standardOutput

        private var mTerminalText              = MICursesText(width: 1, height: 1)
        //private var mTerminalText              = MIShelllText()

        private var mCursor                    = MICursor()

        public var inputReaderFileHandle: FileHandle {
                get { return mInputReaderFileHandle }
                set(hdl){
                        hdl.setReader(reader: self.putInput)
                        let _ = hdl.enableRawMode()
                        mInputReaderFileHandle = hdl
                }
        }

        public var errorReaderFileHandle: FileHandle {
                get { return mErrorReaderFileHandle }
                set(hdl){
                        hdl.setReader(reader: self.putError)
                        let _ = hdl.enableRawMode()
                        mErrorReaderFileHandle = hdl
                }
        }

        public var outputWriterFileHandle: FileHandle {
                get { return mOutputWriterFileHandle }
                set(hdl){
                        let _ = hdl.enableRawMode()
                        mOutputWriterFileHandle = hdl
                }
        }

        public var cursorEnable: Bool {
                get     { return mCursor.enable }
                set(en) { mCursor.enable = en }
        }

        public override func setup(frame frm: CGRect) {
                super.setup(frame: frm)
        }

        public var cursorPosition: MICursorPosition {
                get { return mTerminalText.cursorPosition }
        }

        open override func contentSizeUpdated(pointSize ptsize: CGSize, pixelSize pxsize: CGSize) {
                super.contentSizeUpdated(pointSize: ptsize, pixelSize: pxsize)
                mTerminalText.resize(width: consoleText.width, height: consoleText.height)
        }

        open override func draw(in view: MTKView) {
                mTerminalText.flush(to: self.consoleText)
                mCursor.set(position: self.cursorPosition, in: self.consoleText)
                super.draw(in: view)
        }

        open override var acceptsFirstResponder: Bool {
                return true
        }

        private func putInput(_ str: String) {
                if let err = MITerminalEditor.edit(inputType: .normalInput, text: mTerminalText, code: str) {
                        let errmsg = MIError.errorToString(error: err)
                        NSLog("[Error] \(errmsg)")
                }
        }

        private func putError(_ str: String) {
                if let err = MITerminalEditor.edit(inputType: .errorInput, text: mTerminalText, code: str) {
                        let errmsg = MIError.errorToString(error: err)
                        NSLog("[Error] \(errmsg)")
                }
        }

        open override func keyUp(with event: NSEvent) {
                let ecodes = MIEscapeCode.decode(event: event)
                var etxt: String = ""
                for code in ecodes {
                        etxt += code.encode()
                }
                mOutputWriterFileHandle.write(string: etxt)
        }
}

#endif // os(OSX)

