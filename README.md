# iOS Components Programmatically

[![CI](https://github.com/halilozel1903/iOSComponentsProgrammatically/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/iOSComponentsProgrammatically/actions/workflows/ci.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![UIKit](https://img.shields.io/badge/UI-UIKit-2396F3)
![iOS 26+](https://img.shields.io/badge/iOS-26%2B-000000?logo=apple&logoColor=white)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

Twelve UIKit components, built in code: no storyboards, no XIBs, only Swift and Auto Layout. Each one has a short screen of its own that you can read in a minute.

| The catalog | UIDatePicker | UIPageControl | LabelProgrammatically | ButtonProgrammatically |
| :---: | :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/catalog.png" width="220" alt="The catalog"> | <img src="docs/screenshots/date-picker.png" width="220" alt="UIDatePicker"> | <img src="docs/screenshots/page-control.png" width="220" alt="UIPageControl"> | <img src="docs/screenshots/label.png" width="220" alt="LabelProgrammatically"> | <img src="docs/screenshots/button.png" width="220" alt="ButtonProgrammatically"> |

## The components

| Component | What the screen shows |
|---|---|
| [UILabel](ComponentsCatalog/ComponentsCatalog/Demos/LabelPreviewViewController.swift) | `AttributedString`, and [a label with insets](ComponentsCatalog/ComponentsCatalog/Demos/CatalogInsetLabel.swift) that also works right to left |
| [UIButton](ComponentsCatalog/ComponentsCatalog/Demos/ButtonPreviewViewController.swift) | `UIButton.Configuration`, haptics and a menu |
| [UISwitch](ComponentsCatalog/ComponentsCatalog/Demos/SwitchDemoViewController.swift) | `UIAction` instead of target and selector |
| [UISlider](ComponentsCatalog/ComponentsCatalog/Demos/SliderDemoViewController.swift) | A value that follows the finger |
| [UISegmentedControl](ComponentsCatalog/ComponentsCatalog/Demos/SegmentedControlDemoViewController.swift) | One choice out of a few |
| [UIProgressView](ComponentsCatalog/ComponentsCatalog/Demos/ProgressDemoViewController.swift) | Progress from an async task |
| [UITextField](ComponentsCatalog/ComponentsCatalog/Demos/TextFieldDemoViewController.swift) | The right keyboard, and a check while you type |
| [UITextView](ComponentsCatalog/ComponentsCatalog/Demos/TextViewDemoViewController.swift) | A character limit that also works for pasted text |
| [UIDatePicker](ComponentsCatalog/ComponentsCatalog/Demos/DatePickerDemoViewController.swift) | The inline calendar, and days between two dates |
| [UIStepper](ComponentsCatalog/ComponentsCatalog/Demos/StepperDemoViewController.swift) | Small steps between two limits |
| [UIPageControl](ComponentsCatalog/ComponentsCatalog/Demos/PageControlDemoViewController.swift) | Pages in a `UIScrollView` with Auto Layout |
| [UIAlertController](ComponentsCatalog/ComponentsCatalog/Demos/AlertDemoViewController.swift) | Alerts, and action sheets that also work on the iPad |

## The projects

| Project | What it is |
|---|---|
| [`ComponentsCatalog`](ComponentsCatalog) | All components in one app, in a list with search |
| [`LabelProgrammatically`](LabelProgrammatically) | The smallest possible app for a label |
| [`ButtonProgrammatically`](ButtonProgrammatically) | The same for a button, with async work and an accent menu |

## Run it

Open `ComponentsCatalog/ComponentsCatalog.xcodeproj` in Xcode 26 or later, choose a simulator and press Run.

To add a component, write a view controller in `Demos` and add it to the list in [`ComponentItem.swift`](ComponentsCatalog/ComponentsCatalog/Models/ComponentItem.swift).

## Tests

[`ComponentsCatalogTests`](ComponentsCatalog/ComponentsCatalogTests) tests the search and the label. [`.github/ui-tests`](.github/ui-tests/Tests) uses every component in the simulator and takes the screenshots on this page. CI also runs SwiftLint and swift-format.

## Contributing

Issues and pull requests are welcome.

If this project helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

The code is available under the [MIT License](LICENSE).
