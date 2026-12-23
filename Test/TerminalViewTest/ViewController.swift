//
//  ViewController.swift
//  TerminalViewTest
//
//  Created by Tomoo Hamada on 2026/12/23.
//

import MultiTerminalKit
import Cocoa

class ViewController: NSViewController
{
        @IBOutlet weak var mTerminalView: MITerminalView!

        override func viewDidLoad() {
                super.viewDidLoad()

                // Do any additional setup after loading the view.
        }

        override var representedObject: Any? {
                didSet {
                // Update the view, if already loaded.
                }
        }
}

