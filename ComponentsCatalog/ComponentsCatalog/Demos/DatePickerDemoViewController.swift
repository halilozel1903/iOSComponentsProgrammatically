//
//  DatePickerDemoViewController.swift
//  ComponentsCatalog
//

import UIKit

final class DatePickerDemoViewController: UIViewController {
    private let distanceLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title3)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        return label
    }()

    private lazy var datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .inline
        picker.minimumDate = .now
        picker.tintColor = .systemIndigo
        picker.addAction(UIAction { [weak self] _ in self?.updateDistance() }, for: .valueChanged)
        return picker
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [distanceLabel, datePicker])
        stack.axis = .vertical
        stack.spacing = 20
        DemoLayout.install(stack, in: view)
        updateDistance()
    }

    private func updateDistance() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: .now)
        let day = calendar.startOfDay(for: datePicker.date)
        let days = calendar.dateComponents([.day], from: today, to: day).day ?? 0
        distanceLabel.text =
            switch days {
            case 0: "Today"
            case 1: "Tomorrow"
            default: "In \(days) days"
            }
    }
}
