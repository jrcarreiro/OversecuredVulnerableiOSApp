import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else {
            return
        }

        let window = UIWindow(windowScene: windowScene)
        if Auth.auth().signedIn {
            let mainViewController = MainViewController.styled
            let deeplink = connectionOptions.urlContexts.first?.url
            mainViewController.set(deeplink: deeplink)
            window.rootViewController = mainViewController
        }
        else {
            let loginViewController = LoginViewController.styled
            window.rootViewController = loginViewController
        }

        self.window = window
        window.makeKeyAndVisible()
    }
}
