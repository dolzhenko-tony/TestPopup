//
//  ViewController.swift
//  TestPopup
//

import UIKit
import LNPopupController

final class TestPopupViewController: UIViewController {

  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .red
  }

}

class ViewController: UIViewController {

  @IBAction func buttonTouchUpInside(_ sender: Any) {

    let popup = TestPopupViewController()

    guard let container = tabBarController else { return }

    print("\(rootSource) container=\(type(of: container)) contentView.superview=\(container.popupContentView.superview.map { String(describing: type(of: $0)) } ?? "nil") state=\(container.popupPresentationState.rawValue) tabs=\(container.viewControllers?.count ?? -1)")

    container.popupContentView.allowsContentTransition = false
    container.presentPopupBar(with: popup, openPopup: true) {
      print("\(rootSource) completion state=\(container.popupPresentationState.rawValue)")
    }
  }
  
}
