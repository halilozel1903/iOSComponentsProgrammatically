//
//  DemoLayout.swift
//  ComponentsCatalog
//

import UIKit

enum DemoLayout {
    @MainActor
    static func install(_ stackView: UIStackView, in view: UIView) {
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)

        let guide = view.safeAreaLayoutGuide
        // Sliders and progress bars have no width of their own, so the stack takes the space that is there.
        let width = stackView.widthAnchor.constraint(equalTo: guide.widthAnchor, constant: -48)
        width.priority = .defaultHigh
        NSLayoutConstraint.activate([
            width,
            stackView.centerXAnchor.constraint(equalTo: guide.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: guide.centerYAnchor),
            stackView.leadingAnchor.constraint(greaterThanOrEqualTo: guide.leadingAnchor, constant: 24),
            stackView.trailingAnchor.constraint(lessThanOrEqualTo: guide.trailingAnchor, constant: -24),
            stackView.widthAnchor.constraint(lessThanOrEqualToConstant: 480)
        ])
    }
}
