//
//  Application_utility.swift
//  ThridPartiesLibrary
//
//  Created by Apple on 9/7/25.
//

import UIKit
import FirebaseAuth
import GoogleSignIn
final class Application_utility: NSObject{
    static var rootViewController: UIViewController{
        guard let screen = UIApplication.shared.connectedScenes.first as? UIWindowScene else{
            return .init()
        }
        guard let root = screen.windows.first?.rootViewController else {
            return .init()
        }
        return root
    }
}
