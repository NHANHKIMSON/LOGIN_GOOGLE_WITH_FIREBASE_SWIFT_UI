//
//  ThridPartiesLibraryApp.swift
//  ThridPartiesLibrary
//
//  Created by Apple on 9/7/25.
//

import SwiftUI
import Firebase
import GoogleSignIn

@main
struct ThridPartiesLibraryApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    var body: some Scene {
        WindowGroup {
            InitailView()
        }
    }
}


class AppDelegate: NSObject, UIApplicationDelegate{
    func application(_ application: UIApplication, didFinishLaunchingWithOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool{
        FirebaseApp.configure()
        return true
    }
    
    @available(iOS 9.0, *) // make sure that ios 9.0 up
    
    func application(_ application: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey: Any] = [:]) -> Bool{
        return GIDSignIn.sharedInstance.handle(url)
    }
    
}
