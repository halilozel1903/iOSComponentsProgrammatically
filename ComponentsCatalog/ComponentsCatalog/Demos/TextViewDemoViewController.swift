//
//  TextViewDemoViewController.swift
//  ComponentsCatalog
//

import UIKit

final class TextViewDemoViewController: UIViewController {
    private static let limit = 120

    private let counterLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .footnote)
        label.adjustsFontForContentSizeCategory = true
        label.textColor = .secondaryLabel
        label.textAlignment = .right
        return label
    }()

    private lazy var textView: UITextView = {
        let textView = UITextView()
        textView.font = .preferredFont(forTextStyle: .body)
        textView.adjustsFontForContentSizeCategory = true
        textView.backgroundColor = .secondarySystemBackground
        textView.layer.cornerRadius = 12
        textView.layer.cornerCurve = .continuous
        textView.textContainerInset = UIEdgeInsets(top: 12, left: 8, bottom: 12, right: 8)
        textView.accessibilityLabel = "Note"
        textView.delegate = self
        return textView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [textView, counterLabel])
        stack.axis = .vertical
        stack.spacing = 8
        textView.heightAnchor.constraint(equalToConstant: 160).isActive = true
        DemoLayout.install(stack, in: view)
        updateCounter()
    }

    private func updateCounter() {
        counterLabel.text = "\(textView.text.count) of \(Self.limit)"
    }
}

extension TextViewDemoViewController: UITextViewDelegate {
    /// Also stops a pasted text that is too long.
    func textView(
        _ textView: UITextView,
        shouldChangeTextIn range: NSRange,
        replacementText text: String
    ) -> Bool {
        guard let range = Range(range, in: textView.text) else { return false }
        return textView.text.replacingCharacters(in: range, with: text).count <= Self.limit
    }

    func textViewDidChange(_ textView: UITextView) {
        updateCounter()
    }
}
