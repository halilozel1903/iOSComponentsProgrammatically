//
//  PageControlDemoViewController.swift
//  ComponentsCatalog
//

import UIKit

final class PageControlDemoViewController: UIViewController {
    private let symbols = ["sunrise.fill", "sun.max.fill", "sunset.fill", "moon.stars.fill"]
    private let names = ["Morning", "Noon", "Evening", "Night"]

    private lazy var scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.isPagingEnabled = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.delegate = self
        return scrollView
    }()

    private lazy var pageControl: UIPageControl = {
        let control = UIPageControl()
        control.numberOfPages = symbols.count
        control.currentPageIndicatorTintColor = .systemIndigo
        control.pageIndicatorTintColor = .tertiaryLabel
        control.addAction(
            UIAction { [weak self] _ in self?.scrollToCurrentPage() },
            for: .valueChanged
        )
        return control
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [scrollView, pageControl])
        stack.axis = .vertical
        stack.spacing = 12
        scrollView.heightAnchor.constraint(equalToConstant: 240).isActive = true
        DemoLayout.install(stack, in: view)
        addPages()
    }

    private func addPages() {
        let pages = UIStackView(arrangedSubviews: zip(symbols, names).map(makePage))
        pages.distribution = .fillEqually
        pages.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(pages)
        let content = scrollView.contentLayoutGuide
        let frame = scrollView.frameLayoutGuide
        NSLayoutConstraint.activate([
            pages.topAnchor.constraint(equalTo: content.topAnchor),
            pages.bottomAnchor.constraint(equalTo: content.bottomAnchor),
            pages.leadingAnchor.constraint(equalTo: content.leadingAnchor),
            pages.trailingAnchor.constraint(equalTo: content.trailingAnchor),
            pages.heightAnchor.constraint(equalTo: frame.heightAnchor),
            pages.widthAnchor.constraint(equalTo: frame.widthAnchor, multiplier: CGFloat(symbols.count))
        ])
    }

    private func makePage(symbol: String, name: String) -> UIView {
        var configuration = UIContentUnavailableConfiguration.empty()
        configuration.image = UIImage(systemName: symbol)
        configuration.imageProperties.tintColor = .systemIndigo
        configuration.text = name
        return UIContentUnavailableView(configuration: configuration)
    }

    private func scrollToCurrentPage() {
        let position = CGPoint(x: CGFloat(pageControl.currentPage) * scrollView.bounds.width, y: 0)
        scrollView.setContentOffset(position, animated: true)
    }
}

extension PageControlDemoViewController: UIScrollViewDelegate {
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        pageControl.currentPage = Int((scrollView.contentOffset.x / scrollView.bounds.width).rounded())
    }
}
