//
//  SceneDelegate.swift
//  TestPopup
//

import UIKit
import LNPopupController

/// How the root `UITabBarController` is constructed.
///
/// Only the tab bar controller differs between the two paths — the child
/// view controller comes from `Main.storyboard` either way, so any behaviour
/// difference is attributable to the container alone.
enum RootSource {
  case programmatic
  case storyboard
}

let rootSource: RootSource = .storyboard

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
  var window: UIWindow?

  func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options: UIScene.ConnectionOptions) {
    guard let windowScene = scene as? UIWindowScene else { return }

    let window = UIWindow(windowScene: windowScene)
    window.rootViewController = makeRootViewController()
    window.makeKeyAndVisible()
    self.window = window
  }

  private func makeRootViewController() -> UIViewController {
    switch rootSource {
    case .programmatic:
      return makeProgrammaticTabBarController()
    case .storyboard:
      return storyboard.instantiateInitialViewController()!
    }
  }

  private func makeProgrammaticTabBarController() -> UITabBarController {
    let first = storyboard.instantiateViewController(withIdentifier: "ViewController")

    let tabBarController = UITabBarController()
    tabBarController.viewControllers = [first]
    return tabBarController
  }

  private var storyboard: UIStoryboard {
    UIStoryboard(name: "Main", bundle: nil)
  }
}
