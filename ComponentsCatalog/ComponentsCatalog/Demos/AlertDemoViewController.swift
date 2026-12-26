//
//  AlertDemoViewController.swift
//  ComponentsCatalog
//

import UIKit

final class AlertDemoViewController: UIViewController {
    private let answerLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.text = "No answer yet"
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [
            answerLabel,
            makeButton("Show alert", style: .alert),
            makeButton("Show action sheet", style: .actionSheet)
        ])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 20
        DemoLayout.install(stack, in: view)
    }

    private func makeButton(_ title: String, style: UIAlertController.Style) -> UIButton {
        var configuration = UIButton.Configuration.tinted()
        configuration.title = title
        configuration.baseForegroundColor = .systemIndigo
        configuration.baseBackgroundColor = .systemIndigo
        let action = UIAction { [weak self] action in
            self?.showQuestion(style: style, from: action.sender as? UIView)
        }
        return UIButton(configuration: configuration, primaryAction: action)
    }

    private func showQuestion(style: UIAlertController.Style, from source: UIView?) {
        let alert = UIAlertController(
            title: "Delete the draft?",
            message: "You can't get it back.",
            preferredStyle: style
        )
        for (title, style) in [("Delete", UIAlertAction.Style.destructive), ("Keep", .cancel)] {
            alert.addAction(
                UIAlertAction(title: title, style: style) { [weak self] _ in
                    self?.answerLabel.text = "You chose \(title)"
                })
        }
        // On the iPad, an action sheet is a popover that points to the button.
        alert.popoverPresentationController?.sourceView = source
        present(alert, animated: true)
    }
}
