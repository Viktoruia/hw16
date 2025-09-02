//
//  AppDelegate.swift
//  hw16
//
//  Created by Виктория  on 2.09.25.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        window = UIWindow(frame: UIScreen.main.bounds)
        let startVC = ViewController()
        
        window?.rootViewController = startVC
        window?.makeKeyAndVisible()
        return true
    }
}

