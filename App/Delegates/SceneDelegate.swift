import UIKit
import HotwireNative

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    private var navigators: [Navigator] = []

    private let baseURL = URL(string: "http://localhost:3000")!

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }

        let tabItems: [(name: String, path: String, title: String, icon: String)] = [
            ("dashboard",  "dashboard",         "Home",       "house"),
            ("grammar",    "grammar_references", "Grammar",    "book"),
            ("vocabulary", "vocabulary",         "Vocabulary", "text.word.spacing"),
            ("settings",   "settings",           "Settings",   "gearshape"),
        ]

        navigators = tabItems.map { item in
            Navigator(configuration: Navigator.Configuration(
                name: item.name,
                startLocation: baseURL.appendingPathComponent(item.path)
            ))
        }

        let viewControllers: [UINavigationController] = zip(navigators, tabItems).map { navigator, item in
            let vc = navigator.rootViewController
            vc.tabBarItem = UITabBarItem(
                title: item.title,
                image: UIImage(systemName: item.icon),
                selectedImage: UIImage(systemName: item.icon + ".fill")
            )
            return vc
        }

        navigators.forEach { $0.start() }

        let tabBarController = UITabBarController()
        tabBarController.viewControllers = viewControllers

        window = UIWindow(windowScene: windowScene)
        window?.rootViewController = tabBarController
        window?.makeKeyAndVisible()
    }
}
