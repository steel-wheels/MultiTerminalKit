/*
 * @file MITerminalEditor.swift
 * @description Define MITerminalEditor class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import MultiDataKit
import Foundation

public class MITerminalEditor
{
        public enum InputType {
                case normalInput
                case errorInput
        }

        public static func edit(inputType itype: InputType, text dsttxt: MITerminalText, code srccode: String) -> NSError? {
                switch MIEscapeCode.decode(string: srccode) {
                case .success(let ecodes):
                        for ecode in ecodes {
                                if let err = edit(text: dsttxt, escapeCode: ecode) {
                                        return err
                                }
                        }
                        return nil
                case .failure(let err):
                        return err
                }
        }

        public static func edit(text dsttxt: MITerminalText, escapeCode ecode: MIEscapeCode) -> NSError? {
                var result: NSError? = nil
                switch ecode {
                case .string(let str):
                        dsttxt.put(string: str)
                case .key(let key):
                        switch key {
                        case .carriageReturn:
                                dsttxt.put(string: "\n")
                        default:
                                result = MIError.parseError(message: "Unsupported key: \(key.description)", line: 0)
                        }
                default:
                        result = MIError.parseError(message: "Unsupported code", line: 0)
                }
                return result
        }
}
