//
//  ViewController.swift
//  TerminalViewTest
//
//  Created by Tomoo Hamada on 2026/12/23.
//

import MultiTerminalKit
import MultiDataKit
import Cocoa

class ViewController: NSViewController
{
        @IBOutlet weak var mTerminalView: MITerminalView!

        private var mInputPipe          = Pipe()
        private var mOutputPipe         = Pipe()
        private var mErrorPipe          = Pipe()

        override func viewDidLoad() {
                super.viewDidLoad()

                // Do any additional setup after loading the view.
                mTerminalView.inputReaderFileHandle  = mInputPipe.fileHandleForReading
                mTerminalView.errorReaderFileHandle  = mErrorPipe.fileHandleForReading
                mTerminalView.outputWriterFileHandle = mOutputPipe.fileHandleForWriting

                let _ = mInputPipe.fileHandleForWriting.enableRawMode()
                let _ = mErrorPipe.fileHandleForWriting.enableRawMode()
                let _ = mOutputPipe.fileHandleForReading.enableRawMode()

                mOutputPipe.fileHandleForReading.setReader(reader: self.receiveInput)

                mTerminalView.cursorEnable = true
        }

        private func receiveInput(_ str: String) {
                NSLog("[main] input: \(str)")
                putInput(str)
        }

        private func putInput(_ str: String) {
                let ecode: MIEscapeCode = .string(str)
                mInputPipe.fileHandleForWriting.write(string: ecode.encode())
        }

        private func putError(_ str: String) {
                mErrorPipe.fileHandleForWriting.write(string: str)
        }

        override var representedObject: Any? {
                didSet {
                // Update the view, if already loaded.
                }
        }
}

