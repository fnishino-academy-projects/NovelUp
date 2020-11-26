//
//  SettingsBundleHelper.swift
//  NovelUp
//
//  Created by Felipe Nishino on 26/11/20.
//

import Foundation

typealias SettingsBundle = UserDefaults

extension UserDefaults {
    private enum Keys {
        static let phase1 = "showPhase1"
        static let phase2 = "showPhase2"
        static let phase3 = "showPhase3"
    }
    
    class var showPhase1 : Bool {
        get {
            return standard.bool(forKey: Keys.phase1)
        }
        set {
            standard.set(newValue, forKey: Keys.phase1)
        }
    }
    
    class var showPhase2 : Bool {
        get {
            return standard.bool(forKey: Keys.phase2)
        }
        set {
            standard.set(newValue, forKey: Keys.phase2)
        }
    }
    
    class var showPhase3 : Bool {
        get {
            return standard.bool(forKey: Keys.phase3)
        }
        set {
            standard.set(newValue, forKey: Keys.phase3)
        }
    }
}
