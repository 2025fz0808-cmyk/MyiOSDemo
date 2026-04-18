//
//  SceneDelegate.swift
//  ToolApp
//
//  Created by Vincent on 2026/4/18.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
        // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
        // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
        guard let windowScene = (scene as? UIWindowScene) else { return }
                //guard let _ = (scene as? UIWindowScene) else { return }
                window = UIWindow(windowScene: windowScene)

                // 1️⃣ 创建三个页面
                let homeVC = HomeViewController()
                homeVC.view.backgroundColor = .white
                homeVC.title = "Home"

                let practiceVC = PracticeViewController()
                practiceVC.view.backgroundColor = .white
                practiceVC.title = "练习"

                let meVC = MeViewController()
                meVC.view.backgroundColor = .white
                meVC.title = "我的"

                // 2️⃣ 包装导航控制器（推荐）
                let homeNav = UINavigationController(rootViewController: homeVC)
                let practiceNav = UINavigationController(rootViewController: practiceVC)
                let meNav = UINavigationController(rootViewController: meVC)

                // 3️⃣ 设置 tabBarItem
                homeNav.tabBarItem = UITabBarItem(title: "Home", image: UIImage(systemName: "house"), tag: 0)
                practiceNav.tabBarItem = UITabBarItem(title: "练习", image: UIImage(systemName: "pencil"), tag: 1)
                meNav.tabBarItem = UITabBarItem(title: "Me", image: UIImage(systemName: "person"), tag: 2)

                // 4️⃣ 创建 TabBarController
                let tabBarVC = UITabBarController()
                tabBarVC.viewControllers = [homeNav, practiceNav, meNav]

                // 5️⃣ 设置为根控制器
                window?.rootViewController = tabBarVC
                window?.makeKeyAndVisible()
        //guard let _ = (scene as? UIWindowScene) else { return }
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.

        // Save changes in the application's managed object context when the application transitions to the background.
        (UIApplication.shared.delegate as? AppDelegate)?.saveContext()
    }


}

