//
//  StepperDemoViewController.swift
//  ComponentsCatalog
//

import UIKit

final class StepperDemoViewController: UIViewController {
    private let valueLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        return label
    }()

    private lazy var stepper: UIStepper = {
        let stepper = UIStepper()
        stepper.minimumValue = 1
        stepper.maximumValue = 5
        stepper.value = 2
        // Holding a button doesn't jump from the last value to the first.
        stepper.wraps = false
        stepper.addAction(
            UIAction { [weak self] _ in
                self?.updateValue()
                HapticFeedback.selectionChanged()
            },
            for: .valueChanged
        )
        return stepper
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [valueLabel, stepper])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 20
        DemoLayout.install(stack, in: view)
        updateValue()
    }

    private func updateValue() {
        let count = Int(stepper.value)
        valueLabel.text = count == 1 ? "1 ticket" : "\(count) tickets"
        stepper.accessibilityValue = valueLabel.text
    }
}
