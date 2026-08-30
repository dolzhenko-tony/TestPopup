# TestPopup

Minimal reproduction for [LeoNatan/LNPopupController#644](https://github.com/LeoNatan/LNPopupController/pull/644):
`presentPopupBar(with:openPopup:true)` animates the popup content from the top-left corner instead of rising from the popup bar.

Pinned to LNPopupController **4.5.8**. Xcode 26, iOS 26 simulator.

## Reproduce

1. Open `TestPopup.xcodeproj`, let SPM resolve, run on an iPhone simulator.
2. Tap **Button** → the red popup content grows out of the top-left corner.
3. In `TestPopup/SceneDelegate.swift`, change `let rootSource: RootSource = .programmatic` to `.storyboard` and run again → correct.
   Same child view controller, same call; only the way the `UITabBarController` is constructed differs.
4. Optional: `UserDefaults.standard.set(true, forKey: "__LNPopupEnableSlowTransitionsDebug")` slows the transition to 4 s.

The presenting call is in `TestPopup/ViewController.swift`:

```swift
container.popupContentView.allowsContentTransition = false
container.presentPopupBar(with: TestPopupViewController(), openPopup: true)
```

## Branches

- `main` — reproduces the bug (LNPopupController 4.5.8).
- `fixed-lib` — same project pointed at the fix branch from #644 (`dolzhenko-tony/LNPopupController`, `fix/popup-content-initial-frame`); both `rootSource` values behave identically.
