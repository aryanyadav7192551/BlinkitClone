//
//  ViewController.swift
//  BlinkitClone
//
//  Created by Aryan Yadav on 25/03/26.
//

import UIKit

final class ViewController: UIViewController, UITextFieldDelegate {

    private enum Tab: CaseIterable {
        case home
        case categories
        case orders
        case account

        var title: String {
            switch self {
            case .home: return "Home"
            case .categories: return "Categories"
            case .orders: return "Orders"
            case .account: return "Account"
            }
        }

        var symbol: String {
            switch self {
            case .home: return "house.fill"
            case .categories: return "square.grid.2x2.fill"
            case .orders: return "bag.fill"
            case .account: return "person.fill"
            }
        }
    }

    private struct PromoCard {
        let title: String
        let subtitle: String
        let detail: String
        let colors: [UIColor]
        let category: String
    }

    private struct CategoryItem {
        let title: String
        let color: UIColor
        let symbol: String
    }

    private struct ProductItem {
        let id: String
        let name: String
        let size: String
        let price: Int
        let originalPrice: Int?
        let eta: String
        let category: String
        let subtitle: String
        let rating: Double
        let tintColor: UIColor
        let symbol: String
    }

    private let promos: [PromoCard] = [
        PromoCard(
            title: "Mega\nDiwali Sale",
            subtitle: "Up to 60% off",
            detail: "Snacks & sweets",
            colors: [UIColor(red: 0.98, green: 0.53, blue: 0.22, alpha: 1.0), UIColor(red: 0.86, green: 0.16, blue: 0.2, alpha: 1.0)],
            category: "Snacks"
        ),
        PromoCard(
            title: "Fresh\nVegetables",
            subtitle: "From ₹19",
            detail: "Farm-picked",
            colors: [UIColor(red: 0.39, green: 0.73, blue: 0.27, alpha: 1.0), UIColor(red: 0.17, green: 0.53, blue: 0.21, alpha: 1.0)],
            category: "Vegetables"
        ),
        PromoCard(
            title: "Cool\nDrinks",
            subtitle: "Buy 1 Get 1",
            detail: "Party ready",
            colors: [UIColor(red: 0.16, green: 0.63, blue: 0.87, alpha: 1.0), UIColor(red: 0.11, green: 0.29, blue: 0.69, alpha: 1.0)],
            category: "Cold Drinks"
        )
    ]

    private let categories: [CategoryItem] = [
        CategoryItem(title: "Vegetables", color: UIColor(red: 0.9, green: 0.98, blue: 0.9, alpha: 1.0), symbol: "leaf.fill"),
        CategoryItem(title: "Fruits", color: UIColor(red: 1.0, green: 0.94, blue: 0.82, alpha: 1.0), symbol: "apple.logo"),
        CategoryItem(title: "Dairy", color: UIColor(red: 0.91, green: 0.96, blue: 1.0, alpha: 1.0), symbol: "drop.fill"),
        CategoryItem(title: "Snacks", color: UIColor(red: 1.0, green: 0.9, blue: 0.86, alpha: 1.0), symbol: "birthday.cake.fill"),
        CategoryItem(title: "Bakery", color: UIColor(red: 0.99, green: 0.93, blue: 0.84, alpha: 1.0), symbol: "takeoutbag.and.cup.and.straw.fill"),
        CategoryItem(title: "Cold Drinks", color: UIColor(red: 0.89, green: 0.95, blue: 1.0, alpha: 1.0), symbol: "cup.and.saucer.fill")
    ]

    private let products: [ProductItem] = [
        ProductItem(id: "milk", name: "Amul Taaza Toned Milk", size: "500 ml", price: 31, originalPrice: 34, eta: "8 MINS", category: "Dairy", subtitle: "Fresh morning stock", rating: 4.7, tintColor: UIColor(red: 0.57, green: 0.79, blue: 1.0, alpha: 1.0), symbol: "drop.fill"),
        ProductItem(id: "banana", name: "Banana Robusta", size: "1 kg", price: 42, originalPrice: 50, eta: "10 MINS", category: "Fruits", subtitle: "Naturally sweet bananas", rating: 4.5, tintColor: UIColor(red: 0.99, green: 0.88, blue: 0.21, alpha: 1.0), symbol: "leaf.fill"),
        ProductItem(id: "lays", name: "Lays Magic Masala", size: "52 g", price: 20, originalPrice: nil, eta: "8 MINS", category: "Snacks", subtitle: "Crunchy classic chips", rating: 4.6, tintColor: UIColor(red: 0.98, green: 0.58, blue: 0.2, alpha: 1.0), symbol: "flame.fill"),
        ProductItem(id: "bread", name: "Harvest Brown Bread", size: "400 g", price: 45, originalPrice: 52, eta: "11 MINS", category: "Bakery", subtitle: "Soft slices for breakfast", rating: 4.3, tintColor: UIColor(red: 0.83, green: 0.63, blue: 0.39, alpha: 1.0), symbol: "takeoutbag.and.cup.and.straw.fill"),
        ProductItem(id: "tomato", name: "Fresh Tomato Hybrid", size: "500 g", price: 28, originalPrice: nil, eta: "9 MINS", category: "Vegetables", subtitle: "Red, ripe and salad ready", rating: 4.4, tintColor: UIColor(red: 0.96, green: 0.31, blue: 0.27, alpha: 1.0), symbol: "leaf.circle.fill"),
        ProductItem(id: "cola", name: "Coca-Cola Soft Drink", size: "750 ml", price: 40, originalPrice: 45, eta: "12 MINS", category: "Cold Drinks", subtitle: "Chilled bottle deal", rating: 4.8, tintColor: UIColor(red: 0.81, green: 0.16, blue: 0.18, alpha: 1.0), symbol: "sparkles"),
        ProductItem(id: "curd", name: "Amul Fresh Curd", size: "400 g", price: 36, originalPrice: 40, eta: "8 MINS", category: "Dairy", subtitle: "Thick set curd tub", rating: 4.6, tintColor: UIColor(red: 0.65, green: 0.82, blue: 1.0, alpha: 1.0), symbol: "snowflake"),
        ProductItem(id: "apple", name: "Royal Gala Apple", size: "4 pcs", price: 129, originalPrice: 149, eta: "9 MINS", category: "Fruits", subtitle: "Premium crunchy apples", rating: 4.7, tintColor: UIColor(red: 0.92, green: 0.23, blue: 0.27, alpha: 1.0), symbol: "apple.logo"),
        ProductItem(id: "biscuits", name: "Britannia Good Day", size: "200 g", price: 35, originalPrice: nil, eta: "7 MINS", category: "Snacks", subtitle: "Butter cookies family pack", rating: 4.4, tintColor: UIColor(red: 0.93, green: 0.66, blue: 0.22, alpha: 1.0), symbol: "sun.max.fill"),
        ProductItem(id: "croissant", name: "Butter Croissant", size: "Pack of 2", price: 79, originalPrice: 89, eta: "12 MINS", category: "Bakery", subtitle: "Flaky baked fresh today", rating: 4.5, tintColor: UIColor(red: 0.78, green: 0.59, blue: 0.3, alpha: 1.0), symbol: "moon.stars.fill"),
        ProductItem(id: "onion", name: "Red Onion", size: "1 kg", price: 39, originalPrice: 44, eta: "10 MINS", category: "Vegetables", subtitle: "Kitchen essential stock", rating: 4.2, tintColor: UIColor(red: 0.74, green: 0.34, blue: 0.64, alpha: 1.0), symbol: "circle.hexagongrid.fill"),
        ProductItem(id: "juice", name: "Tropicana Orange Juice", size: "1 L", price: 119, originalPrice: 135, eta: "12 MINS", category: "Cold Drinks", subtitle: "No added fizz, pure juice", rating: 4.6, tintColor: UIColor(red: 0.98, green: 0.56, blue: 0.16, alpha: 1.0), symbol: "carton.fill")
    ]

    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()
    private let bottomBar = UIVisualEffectView(effect: UIBlurEffect(style: .systemChromeMaterialLight))
    private let cartSummaryButton = UIButton(type: .system)
    private let searchField = UITextField()
    private let subtitleLabel = UILabel()
    private var tabButtons: [Tab: UIButton] = [:]

    private var selectedTab: Tab = .home
    private var selectedCategory: String?
    private var cart: [String: Int] = [:]
    private var searchText = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        configureLayout()
        renderContent()
        updateHeader()
        updateTabBarSelection()
    }

    private func configureLayout() {
        let headerView = makeHeaderView()
        let bodyView = makeBodyView()
        let tabBarView = makeBottomTabBar()

        [headerView, scrollView, bottomBar, cartSummaryButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }

        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            bottomBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            bottomBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            bottomBar.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10),
            bottomBar.heightAnchor.constraint(equalToConstant: 72),

            cartSummaryButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            cartSummaryButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            cartSummaryButton.bottomAnchor.constraint(equalTo: bottomBar.topAnchor, constant: -10),
            cartSummaryButton.heightAnchor.constraint(equalToConstant: 56),

            scrollView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        bottomBar.layer.cornerRadius = 24
        bottomBar.clipsToBounds = true
        bottomBar.contentView.addSubview(tabBarView)
        tabBarView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            tabBarView.topAnchor.constraint(equalTo: bottomBar.contentView.topAnchor),
            tabBarView.leadingAnchor.constraint(equalTo: bottomBar.contentView.leadingAnchor),
            tabBarView.trailingAnchor.constraint(equalTo: bottomBar.contentView.trailingAnchor),
            tabBarView.bottomAnchor.constraint(equalTo: bottomBar.contentView.bottomAnchor)
        ])

        cartSummaryButton.configuration = .filled()
        cartSummaryButton.configuration?.cornerStyle = .large
        cartSummaryButton.configuration?.baseBackgroundColor = UIColor(red: 0.16, green: 0.63, blue: 0.18, alpha: 1.0)
        cartSummaryButton.configuration?.baseForegroundColor = .white
        cartSummaryButton.configuration?.image = UIImage(systemName: "bag.fill")
        cartSummaryButton.configuration?.imagePadding = 8
        cartSummaryButton.addTarget(self, action: #selector(showOrdersTab), for: .touchUpInside)

        scrollView.addSubview(bodyView)
        bodyView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            bodyView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 18),
            bodyView.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 16),
            bodyView.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -16),
            bodyView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -140)
        ])
    }

    private func makeHeaderView() -> UIView {
        let container = UIView()
        container.backgroundColor = UIColor(red: 0.99, green: 0.84, blue: 0.12, alpha: 1.0)

        let brandRow = UIStackView()
        brandRow.axis = .horizontal
        brandRow.alignment = .center
        brandRow.spacing = 12

        let brandStack = UIStackView()
        brandStack.axis = .vertical
        brandStack.spacing = 2

        let titleLabel = UILabel()
        titleLabel.text = "blinkit"
        titleLabel.font = .systemFont(ofSize: 28, weight: .black)
        titleLabel.textColor = .black

        subtitleLabel.font = .systemFont(ofSize: 14, weight: .semibold)
        subtitleLabel.textColor = UIColor.black.withAlphaComponent(0.72)

        let addressLabel = UILabel()
        addressLabel.text = "Home • 221B Baker Street"
        addressLabel.font = .systemFont(ofSize: 12, weight: .medium)
        addressLabel.textColor = UIColor.black.withAlphaComponent(0.65)

        brandStack.addArrangedSubview(titleLabel)
        brandStack.addArrangedSubview(subtitleLabel)
        brandStack.addArrangedSubview(addressLabel)

        let avatar = UIButton(type: .system)
        avatar.setTitle("AY", for: .normal)
        avatar.setTitleColor(.black, for: .normal)
        avatar.titleLabel?.font = .systemFont(ofSize: 15, weight: .bold)
        avatar.backgroundColor = UIColor.white.withAlphaComponent(0.58)
        avatar.layer.cornerRadius = 22
        avatar.addTarget(self, action: #selector(showAccountTab), for: .touchUpInside)
        avatar.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            avatar.widthAnchor.constraint(equalToConstant: 44),
            avatar.heightAnchor.constraint(equalToConstant: 44)
        ])

        brandRow.addArrangedSubview(brandStack)
        brandRow.addArrangedSubview(UIView())
        brandRow.addArrangedSubview(avatar)

        let searchBar = UIView()
        searchBar.backgroundColor = .white
        searchBar.layer.cornerRadius = 16

        let searchIcon = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        searchIcon.tintColor = .darkGray

        searchField.placeholder = "Search 'milk', 'fruits', 'snacks'..."
        searchField.font = .systemFont(ofSize: 15, weight: .medium)
        searchField.textColor = .black
        searchField.delegate = self
        searchField.clearButtonMode = .whileEditing
        searchField.autocorrectionType = .no
        searchField.returnKeyType = .search
        searchField.addTarget(self, action: #selector(searchChanged), for: .editingChanged)

        let micButton = UIButton(type: .system)
        micButton.setImage(UIImage(systemName: "mic.fill"), for: .normal)
        micButton.tintColor = UIColor(red: 0.18, green: 0.57, blue: 0.21, alpha: 1.0)
        micButton.addTarget(self, action: #selector(fillDemoSearch), for: .touchUpInside)

        let searchRow = UIStackView(arrangedSubviews: [searchIcon, searchField, micButton])
        searchRow.axis = .horizontal
        searchRow.alignment = .center
        searchRow.spacing = 10
        searchRow.translatesAutoresizingMaskIntoConstraints = false
        searchBar.addSubview(searchRow)

        NSLayoutConstraint.activate([
            searchRow.topAnchor.constraint(equalTo: searchBar.topAnchor, constant: 14),
            searchRow.leadingAnchor.constraint(equalTo: searchBar.leadingAnchor, constant: 14),
            searchRow.trailingAnchor.constraint(equalTo: searchBar.trailingAnchor, constant: -14),
            searchRow.bottomAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: -14),
            searchBar.heightAnchor.constraint(equalToConstant: 56)
        ])

        let wrapper = UIStackView(arrangedSubviews: [brandRow, searchBar])
        wrapper.axis = .vertical
        wrapper.spacing = 18
        wrapper.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(wrapper)

        NSLayoutConstraint.activate([
            wrapper.topAnchor.constraint(equalTo: container.safeAreaLayoutGuide.topAnchor, constant: 10),
            wrapper.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            wrapper.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            wrapper.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -18)
        ])

        return container
    }

    private func makeBodyView() -> UIView {
        contentStack.axis = .vertical
        contentStack.spacing = 20

        let container = UIView()
        container.addSubview(contentStack)
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            contentStack.topAnchor.constraint(equalTo: container.topAnchor),
            contentStack.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            contentStack.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])

        return container
    }

    private func makeBottomTabBar() -> UIView {
        let row = UIStackView()
        row.axis = .horizontal
        row.distribution = .fillEqually
        row.alignment = .fill

        Tab.allCases.forEach { tab in
            let button = UIButton(type: .system)
            button.tag = Tab.allCases.firstIndex(of: tab) ?? 0
            button.tintColor = .gray
            button.setTitle(tab.title, for: .normal)
            button.setImage(UIImage(systemName: tab.symbol), for: .normal)
            button.titleLabel?.font = .systemFont(ofSize: 11, weight: .medium)
            button.configuration = .plain()
            button.configuration?.imagePlacement = .top
            button.configuration?.imagePadding = 6
            button.configuration?.titleAlignment = .center
            button.configuration?.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0)
            button.addTarget(self, action: #selector(tabTapped(_:)), for: .touchUpInside)
            tabButtons[tab] = button
            row.addArrangedSubview(button)
        }

        return row
    }

    private func renderContent() {
        UIView.transition(with: contentStack, duration: 0.22, options: [.transitionCrossDissolve, .allowAnimatedContent]) {
            self.contentStack.arrangedSubviews.forEach {
                self.contentStack.removeArrangedSubview($0)
                $0.removeFromSuperview()
            }

            switch self.selectedTab {
            case .home:
                self.renderHome()
            case .categories:
                self.renderCategoriesTab()
            case .orders:
                self.renderOrdersTab()
            case .account:
                self.renderAccountTab()
            }
        }

        updateHeader()
        updateCartSummary()
        updateTabBarSelection()
    }

    private func renderHome() {
        contentStack.addArrangedSubview(makeDeliveryStrip())
        contentStack.addArrangedSubview(makeHeroCards())
        contentStack.addArrangedSubview(makeSectionHeader(title: "Shop By Category", subtitle: "Essentials delivered faster than a quick grocery run"))
        contentStack.addArrangedSubview(makeCategoryGrid())
        contentStack.addArrangedSubview(makeSectionHeader(title: filteredProducts.isEmpty ? "No Matches Found" : "Bestsellers", subtitle: filteredProducts.isEmpty ? "Try another search or clear the category filter." : "Picked to match the Blinkit home feed"))
        contentStack.addArrangedSubview(makeProductGrid(items: Array(filteredProducts.prefix(6))))
        contentStack.addArrangedSubview(makeSectionHeader(title: "Store In Focus", subtitle: "Fresh vegetables, bakery picks, and everyday staples"))
        contentStack.addArrangedSubview(makeStoreSpotlight())
    }

    private func renderCategoriesTab() {
        contentStack.addArrangedSubview(makeSectionHeader(title: "Categories", subtitle: "Tap any aisle to filter the storefront below"))
        contentStack.addArrangedSubview(makeCategoryGrid())
        contentStack.addArrangedSubview(makeSectionHeader(title: selectedCategory ?? "All Products", subtitle: "\(filteredProducts.count) items available right now"))
        contentStack.addArrangedSubview(makeProductGrid(items: filteredProducts))
    }

    private func renderOrdersTab() {
        contentStack.addArrangedSubview(makeSectionHeader(title: "Your Basket", subtitle: cart.isEmpty ? "Add products from the home screen to start an order" : "Review the items you added"))

        let items = cartItems
        if items.isEmpty {
            contentStack.addArrangedSubview(makeEmptyState(
                symbol: "cart.fill",
                title: "Your basket is empty",
                message: "Tap ADD on products to build a working Blinkit-style order flow."
            ))
            return
        }

        items.forEach { item in
            contentStack.addArrangedSubview(makeOrderCard(item))
        }

        contentStack.addArrangedSubview(makeBillCard())
    }

    private func renderAccountTab() {
        contentStack.addArrangedSubview(makeSectionHeader(title: "Account", subtitle: "A lightweight profile view to keep the clone usable"))
        contentStack.addArrangedSubview(makeProfileCard())
        contentStack.addArrangedSubview(makeSectionHeader(title: "Quick Actions", subtitle: "Common account shortcuts"))
        contentStack.addArrangedSubview(makeQuickActionsCard())
    }

    private func updateHeader() {
        switch selectedTab {
        case .home:
            subtitleLabel.text = "Delivery in 8 minutes"
        case .categories:
            subtitleLabel.text = selectedCategory ?? "Explore every aisle"
        case .orders:
            subtitleLabel.text = "\(totalCartItems) item\(totalCartItems == 1 ? "" : "s") in basket"
        case .account:
            subtitleLabel.text = "Manage profile and addresses"
        }
    }

    private func updateTabBarSelection() {
        tabButtons.forEach { tab, button in
            let selected = tab == selectedTab
            button.tintColor = selected ? .black : .gray
            button.setTitleColor(selected ? .black : .gray, for: .normal)
            button.titleLabel?.font = .systemFont(ofSize: 11, weight: selected ? .bold : .medium)
            button.backgroundColor = selected ? UIColor(red: 0.99, green: 0.84, blue: 0.12, alpha: 1.0) : .clear
            button.layer.cornerRadius = 18
        }
    }

    private func updateCartSummary() {
        let hidden = totalCartItems == 0
        cartSummaryButton.isHidden = hidden
        guard hidden == false else { return }

        let rupees = totalPrice
        cartSummaryButton.configuration?.title = "\(totalCartItems) item\(totalCartItems == 1 ? "" : "s") | ₹\(rupees) • View basket"
    }

    private var filteredProducts: [ProductItem] {
        let categoryFiltered = products.filter { item in
            guard let selectedCategory else { return true }
            return item.category == selectedCategory
        }

        guard searchText.isEmpty == false else {
            return categoryFiltered
        }

        return categoryFiltered.filter { item in
            item.name.localizedCaseInsensitiveContains(searchText) ||
            item.category.localizedCaseInsensitiveContains(searchText)
        }
    }

    private var cartItems: [(ProductItem, Int)] {
        products.compactMap { item in
            guard let quantity = cart[item.id], quantity > 0 else { return nil }
            return (item, quantity)
        }
    }

    private var totalCartItems: Int {
        cart.values.reduce(0, +)
    }

    private var totalPrice: Int {
        cartItems.reduce(0) { partialResult, pair in
            partialResult + (pair.0.price * pair.1)
        }
    }

    private func makeDeliveryStrip() -> UIView {
        let container = UIView()
        container.backgroundColor = .white
        container.layer.cornerRadius = 20

        let leftBadge = pillLabel(
            text: selectedCategory == nil ? "FREE DELIVERY" : selectedCategory!.uppercased(),
            backgroundColor: UIColor(red: 0.88, green: 0.94, blue: 0.84, alpha: 1.0),
            textColor: UIColor(red: 0.16, green: 0.46, blue: 0.17, alpha: 1.0)
        )

        let messageLabel = UILabel()
        messageLabel.numberOfLines = 0
        messageLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        messageLabel.text = selectedCategory == nil
            ? "Get fruits, snacks and daily needs in under 10 minutes"
            : "Browsing \(selectedCategory!) with live search and cart actions enabled"

        let lightning = UIImageView(image: UIImage(systemName: "bolt.fill"))
        lightning.tintColor = UIColor(red: 0.99, green: 0.73, blue: 0.0, alpha: 1.0)

        let row = UIStackView(arrangedSubviews: [leftBadge, messageLabel, lightning])
        row.axis = .horizontal
        row.spacing = 12
        row.alignment = .center
        row.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(row)

        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: container.topAnchor, constant: 14),
            row.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 14),
            row.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -14),
            row.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -14)
        ])

        return container
    }

    private func makeHeroCards() -> UIView {
        let scroll = UIScrollView()
        scroll.showsHorizontalScrollIndicator = false
        scroll.heightAnchor.constraint(equalToConstant: 154).isActive = true

        let row = UIStackView()
        row.axis = .horizontal
        row.spacing = 12
        row.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(row)

        promos.forEach { promo in
            row.addArrangedSubview(makePromoCard(promo))
        }

        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor),
            row.leadingAnchor.constraint(equalTo: scroll.contentLayoutGuide.leadingAnchor),
            row.trailingAnchor.constraint(equalTo: scroll.contentLayoutGuide.trailingAnchor),
            row.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor),
            row.heightAnchor.constraint(equalTo: scroll.frameLayoutGuide.heightAnchor)
        ])

        return scroll
    }

    private func makeSectionHeader(title: String, subtitle: String) -> UIView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 21, weight: .bold)
        titleLabel.textColor = .black

        let subtitleLabel = UILabel()
        subtitleLabel.text = subtitle
        subtitleLabel.font = .systemFont(ofSize: 13, weight: .medium)
        subtitleLabel.textColor = .darkGray
        subtitleLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        stack.axis = .vertical
        stack.spacing = 4
        return stack
    }

    private func makeCategoryGrid() -> UIView {
        let rows = UIStackView()
        rows.axis = .vertical
        rows.spacing = 12

        for rowIndex in stride(from: 0, to: categories.count, by: 3) {
            let row = UIStackView()
            row.axis = .horizontal
            row.spacing = 12
            row.distribution = .fillEqually

            for item in categories[rowIndex..<min(rowIndex + 3, categories.count)] {
                row.addArrangedSubview(makeCategoryCard(item))
            }

            rows.addArrangedSubview(row)
        }

        if selectedCategory != nil {
            let clearButton = UIButton(type: .system)
            clearButton.configuration = .filled()
            clearButton.configuration?.baseBackgroundColor = .black
            clearButton.configuration?.baseForegroundColor = .white
            clearButton.configuration?.cornerStyle = .capsule
            clearButton.configuration?.title = "Clear filter"
            clearButton.addTarget(self, action: #selector(clearCategoryFilter), for: .touchUpInside)
            rows.addArrangedSubview(clearButton)
        }

        return rows
    }

    private func makeProductGrid(items: [ProductItem]) -> UIView {
        if items.isEmpty {
            return makeEmptyState(
                symbol: "magnifyingglass",
                title: "No products match this search",
                message: "Try a broader term like milk, snacks, fruits, or clear the selected category."
            )
        }

        let rows = UIStackView()
        rows.axis = .vertical
        rows.spacing = 12

        for rowIndex in stride(from: 0, to: items.count, by: 2) {
            let row = UIStackView()
            row.axis = .horizontal
            row.spacing = 12
            row.distribution = .fillEqually

            let slice = items[rowIndex..<min(rowIndex + 2, items.count)]
            slice.forEach { row.addArrangedSubview(makeProductCard($0)) }

            if slice.count == 1 {
                row.addArrangedSubview(UIView())
            }

            rows.addArrangedSubview(row)
        }

        return rows
    }

    private func makeStoreSpotlight() -> UIView {
        let container = UIView()
        container.backgroundColor = .white
        container.layer.cornerRadius = 24

        let imagePanel = UIView()
        imagePanel.translatesAutoresizingMaskIntoConstraints = false
        imagePanel.backgroundColor = UIColor(red: 0.94, green: 1.0, blue: 0.86, alpha: 1.0)
        imagePanel.layer.cornerRadius = 18

        let basketIcon = UIImageView(image: UIImage(systemName: "basket.fill"))
        basketIcon.tintColor = UIColor(red: 0.22, green: 0.62, blue: 0.18, alpha: 1.0)
        basketIcon.translatesAutoresizingMaskIntoConstraints = false
        imagePanel.addSubview(basketIcon)

        let infoStack = UIStackView()
        infoStack.axis = .vertical
        infoStack.spacing = 8

        let nameLabel = UILabel()
        nameLabel.text = "Fresh Harvest Store"
        nameLabel.font = .systemFont(ofSize: 20, weight: .bold)

        let descLabel = UILabel()
        descLabel.text = "Vegetables, herbs, fruits, breads and breakfast supplies curated like the Blinkit storefront."
        descLabel.font = .systemFont(ofSize: 13, weight: .medium)
        descLabel.textColor = .darkGray
        descLabel.numberOfLines = 0

        let chips = UIStackView(arrangedSubviews: [
            pillLabel(text: "4.8 ★", backgroundColor: UIColor(red: 1.0, green: 0.95, blue: 0.82, alpha: 1.0), textColor: .black),
            pillLabel(text: "₹0 delivery", backgroundColor: UIColor(red: 0.89, green: 0.97, blue: 0.88, alpha: 1.0), textColor: .black),
            pillLabel(text: "Open now", backgroundColor: UIColor(red: 0.94, green: 0.94, blue: 0.94, alpha: 1.0), textColor: .black)
        ])
        chips.axis = .horizontal
        chips.spacing = 8

        let ctaButton = UIButton(type: .system)
        ctaButton.configuration = .filled()
        ctaButton.configuration?.baseBackgroundColor = UIColor(red: 0.17, green: 0.62, blue: 0.18, alpha: 1.0)
        ctaButton.configuration?.baseForegroundColor = .white
        ctaButton.configuration?.cornerStyle = .capsule
        ctaButton.configuration?.title = "Browse store"
        ctaButton.configuration?.image = UIImage(systemName: "arrow.right")
        ctaButton.configuration?.imagePadding = 8
        ctaButton.addTarget(self, action: #selector(browseVegetables), for: .touchUpInside)

        infoStack.addArrangedSubview(nameLabel)
        infoStack.addArrangedSubview(descLabel)
        infoStack.addArrangedSubview(chips)
        infoStack.addArrangedSubview(ctaButton)

        let wrapper = UIStackView(arrangedSubviews: [imagePanel, infoStack])
        wrapper.axis = .horizontal
        wrapper.alignment = .center
        wrapper.spacing = 14
        wrapper.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(wrapper)

        NSLayoutConstraint.activate([
            wrapper.topAnchor.constraint(equalTo: container.topAnchor, constant: 16),
            wrapper.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            wrapper.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            wrapper.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -16),

            imagePanel.widthAnchor.constraint(equalToConstant: 104),
            imagePanel.heightAnchor.constraint(equalToConstant: 128),

            basketIcon.centerXAnchor.constraint(equalTo: imagePanel.centerXAnchor),
            basketIcon.centerYAnchor.constraint(equalTo: imagePanel.centerYAnchor),
            basketIcon.widthAnchor.constraint(equalToConstant: 44),
            basketIcon.heightAnchor.constraint(equalToConstant: 44)
        ])

        return container
    }

    private func makePromoCard(_ promo: PromoCard) -> UIView {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 236).isActive = true
        button.contentHorizontalAlignment = .fill
        button.contentVerticalAlignment = .fill
        button.tag = categories.firstIndex { $0.title == promo.category } ?? 0
        button.addTarget(self, action: #selector(promoTapped(_:)), for: .touchUpInside)

        let card = GradientView(colors: promo.colors)
        card.isUserInteractionEnabled = false
        card.layer.cornerRadius = 24
        card.clipsToBounds = true
        card.translatesAutoresizingMaskIntoConstraints = false
        button.addSubview(card)

        let titleLabel = UILabel()
        titleLabel.text = promo.title
        titleLabel.font = .systemFont(ofSize: 24, weight: .black)
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 0

        let subtitleLabel = UILabel()
        subtitleLabel.text = promo.subtitle
        subtitleLabel.font = .systemFont(ofSize: 16, weight: .bold)
        subtitleLabel.textColor = .white

        let detailLabel = UILabel()
        detailLabel.text = promo.detail
        detailLabel.font = .systemFont(ofSize: 13, weight: .medium)
        detailLabel.textColor = UIColor.white.withAlphaComponent(0.9)

        let badge = pillLabel(text: "SHOP NOW", backgroundColor: UIColor.white.withAlphaComponent(0.2), textColor: .white)

        let stack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel, detailLabel, badge])
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(stack)

        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: button.topAnchor),
            card.leadingAnchor.constraint(equalTo: button.leadingAnchor),
            card.trailingAnchor.constraint(equalTo: button.trailingAnchor),
            card.bottomAnchor.constraint(equalTo: button.bottomAnchor),

            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 18),
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 18),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: card.trailingAnchor, constant: -18),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -18)
        ])

        return button
    }

    private func makeCategoryCard(_ item: CategoryItem) -> UIView {
        let button = UIButton(type: .system)
        button.tag = categories.firstIndex { $0.title == item.title } ?? 0
        button.addTarget(self, action: #selector(categoryTapped(_:)), for: .touchUpInside)

        let card = UIView()
        card.backgroundColor = item.title == selectedCategory ? UIColor(red: 0.99, green: 0.84, blue: 0.12, alpha: 1.0) : item.color
        card.layer.cornerRadius = 18
        card.isUserInteractionEnabled = false
        card.translatesAutoresizingMaskIntoConstraints = false
        button.addSubview(card)

        let iconWrap = UIView()
        iconWrap.backgroundColor = UIColor.white.withAlphaComponent(0.65)
        iconWrap.layer.cornerRadius = 22
        iconWrap.translatesAutoresizingMaskIntoConstraints = false

        let icon = UIImageView(image: UIImage(systemName: item.symbol))
        icon.tintColor = .black
        icon.translatesAutoresizingMaskIntoConstraints = false
        iconWrap.addSubview(icon)

        let titleLabel = UILabel()
        titleLabel.text = item.title
        titleLabel.font = .systemFont(ofSize: 14, weight: .bold)
        titleLabel.textColor = .black
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 2

        let stack = UIStackView(arrangedSubviews: [iconWrap, titleLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 10
        stack.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(stack)

        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: button.topAnchor),
            card.leadingAnchor.constraint(equalTo: button.leadingAnchor),
            card.trailingAnchor.constraint(equalTo: button.trailingAnchor),
            card.bottomAnchor.constraint(equalTo: button.bottomAnchor),
            card.heightAnchor.constraint(equalToConstant: 118),

            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 8),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -8),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -12),

            iconWrap.widthAnchor.constraint(equalToConstant: 44),
            iconWrap.heightAnchor.constraint(equalToConstant: 44),
            icon.centerXAnchor.constraint(equalTo: iconWrap.centerXAnchor),
            icon.centerYAnchor.constraint(equalTo: iconWrap.centerYAnchor),
            icon.widthAnchor.constraint(equalToConstant: 22),
            icon.heightAnchor.constraint(equalToConstant: 22)
        ])

        return button
    }

    private func makeProductCard(_ item: ProductItem) -> UIView {
        let card = UIView()
        card.backgroundColor = .white
        card.layer.cornerRadius = 20

        let imageBlock = UIView()
        imageBlock.backgroundColor = UIColor(red: 0.96, green: 0.96, blue: 0.96, alpha: 1.0)
        imageBlock.layer.cornerRadius = 18
        imageBlock.translatesAutoresizingMaskIntoConstraints = false

        let imageIcon = UIImageView(image: UIImage(systemName: item.symbol))
        imageIcon.tintColor = item.tintColor
        imageIcon.translatesAutoresizingMaskIntoConstraints = false
        imageBlock.addSubview(imageIcon)

        let eta = pillLabel(text: item.eta, backgroundColor: UIColor(red: 1.0, green: 0.94, blue: 0.82, alpha: 1.0), textColor: .black)

        let nameLabel = UILabel()
        nameLabel.text = item.name
        nameLabel.font = .systemFont(ofSize: 15, weight: .bold)
        nameLabel.numberOfLines = 2

        let sizeLabel = UILabel()
        sizeLabel.text = item.size
        sizeLabel.font = .systemFont(ofSize: 12, weight: .medium)
        sizeLabel.textColor = .gray

        let subtitleLabel = UILabel()
        subtitleLabel.text = item.subtitle
        subtitleLabel.font = .systemFont(ofSize: 12, weight: .medium)
        subtitleLabel.textColor = UIColor.darkGray
        subtitleLabel.numberOfLines = 2

        let ratingLabel = pillLabel(
            text: "★ \(String(format: "%.1f", item.rating))",
            backgroundColor: UIColor(red: 0.89, green: 0.97, blue: 0.88, alpha: 1.0),
            textColor: .black
        )

        let priceLabel = UILabel()
        priceLabel.text = "₹\(item.price)"
        priceLabel.font = .systemFont(ofSize: 18, weight: .bold)

        let originalPriceLabel = UILabel()
        if let originalPrice = item.originalPrice {
            let attributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 12, weight: .medium),
                .foregroundColor: UIColor.gray,
                .strikethroughStyle: NSUnderlineStyle.single.rawValue
            ]
            originalPriceLabel.attributedText = NSAttributedString(string: "₹\(originalPrice)", attributes: attributes)
        }

        let quantity = cart[item.id, default: 0]
        let controls = quantity == 0 ? makeAddButton(for: item) : makeQuantityControl(for: item, quantity: quantity)

        let leftPriceStack = UIStackView(arrangedSubviews: [priceLabel, originalPriceLabel])
        leftPriceStack.axis = .vertical
        leftPriceStack.spacing = 2

        let priceRow = UIStackView(arrangedSubviews: [leftPriceStack, UIView(), controls])
        priceRow.axis = .horizontal
        priceRow.alignment = .center

        let metaRow = UIStackView(arrangedSubviews: [eta, ratingLabel, UIView()])
        metaRow.axis = .horizontal
        metaRow.alignment = .center
        metaRow.spacing = 8

        let stack = UIStackView(arrangedSubviews: [imageBlock, metaRow, nameLabel, sizeLabel, subtitleLabel, priceRow])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -14),

            imageBlock.heightAnchor.constraint(equalToConstant: 120),
            imageIcon.centerXAnchor.constraint(equalTo: imageBlock.centerXAnchor),
            imageIcon.centerYAnchor.constraint(equalTo: imageBlock.centerYAnchor),
            imageIcon.widthAnchor.constraint(equalToConstant: 40),
            imageIcon.heightAnchor.constraint(equalToConstant: 40)
        ])

        return card
    }

    private func makeOrderCard(_ pair: (ProductItem, Int)) -> UIView {
        let item = pair.0
        let quantity = pair.1

        let card = UIView()
        card.backgroundColor = .white
        card.layer.cornerRadius = 20

        let iconWrap = UIView()
        iconWrap.backgroundColor = UIColor(red: 0.96, green: 0.96, blue: 0.96, alpha: 1.0)
        iconWrap.layer.cornerRadius = 18
        iconWrap.translatesAutoresizingMaskIntoConstraints = false

        let icon = UIImageView(image: UIImage(systemName: item.symbol))
        icon.tintColor = item.tintColor
        icon.translatesAutoresizingMaskIntoConstraints = false
        iconWrap.addSubview(icon)

        let nameLabel = UILabel()
        nameLabel.text = item.name
        nameLabel.font = .systemFont(ofSize: 16, weight: .bold)
        nameLabel.numberOfLines = 2

        let detailLabel = UILabel()
        detailLabel.text = "\(item.size) • \(item.eta)"
        detailLabel.font = .systemFont(ofSize: 12, weight: .medium)
        detailLabel.textColor = .gray

        let subtitleLabel = UILabel()
        subtitleLabel.text = item.subtitle
        subtitleLabel.font = .systemFont(ofSize: 12, weight: .medium)
        subtitleLabel.textColor = .darkGray
        subtitleLabel.numberOfLines = 2

        let totalLabel = UILabel()
        totalLabel.text = "₹\(item.price * quantity)"
        totalLabel.font = .systemFont(ofSize: 18, weight: .bold)

        let info = UIStackView(arrangedSubviews: [nameLabel, detailLabel, subtitleLabel, totalLabel])
        info.axis = .vertical
        info.spacing = 6

        let controls = makeQuantityControl(for: item, quantity: quantity)

        let row = UIStackView(arrangedSubviews: [iconWrap, info, controls])
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 12
        row.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(row)

        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            row.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            row.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),
            row.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -14),

            iconWrap.widthAnchor.constraint(equalToConstant: 64),
            iconWrap.heightAnchor.constraint(equalToConstant: 64),
            icon.centerXAnchor.constraint(equalTo: iconWrap.centerXAnchor),
            icon.centerYAnchor.constraint(equalTo: iconWrap.centerYAnchor),
            icon.widthAnchor.constraint(equalToConstant: 28),
            icon.heightAnchor.constraint(equalToConstant: 28)
        ])

        return card
    }

    private func makeBillCard() -> UIView {
        let card = UIView()
        card.backgroundColor = .white
        card.layer.cornerRadius = 24

        let lines = UIStackView()
        lines.axis = .vertical
        lines.spacing = 12

        lines.addArrangedSubview(makeBillRow(title: "Item total", value: "₹\(totalPrice)"))
        lines.addArrangedSubview(makeBillRow(title: "Delivery fee", value: totalPrice > 199 ? "FREE" : "₹25"))
        lines.addArrangedSubview(makeBillRow(title: "Handling fee", value: "₹7"))
        lines.addArrangedSubview(makeBillRow(title: "To pay", value: "₹\(totalPrice + (totalPrice > 199 ? 7 : 32))", emphasized: true))

        let checkoutButton = UIButton(type: .system)
        checkoutButton.configuration = .filled()
        checkoutButton.configuration?.baseBackgroundColor = UIColor(red: 0.16, green: 0.63, blue: 0.18, alpha: 1.0)
        checkoutButton.configuration?.baseForegroundColor = .white
        checkoutButton.configuration?.cornerStyle = .capsule
        checkoutButton.configuration?.title = "Place order"
        checkoutButton.addTarget(self, action: #selector(placeOrder), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [lines, checkoutButton])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16)
        ])

        return card
    }

    private func makeBillRow(title: String, value: String, emphasized: Bool = false) -> UIView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: emphasized ? 16 : 14, weight: emphasized ? .bold : .medium)

        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = .systemFont(ofSize: emphasized ? 18 : 15, weight: emphasized ? .bold : .semibold)
        valueLabel.textAlignment = .right

        let row = UIStackView(arrangedSubviews: [titleLabel, UIView(), valueLabel])
        row.axis = .horizontal
        row.alignment = .center
        return row
    }

    private func makeProfileCard() -> UIView {
        let card = UIView()
        card.backgroundColor = .white
        card.layer.cornerRadius = 24

        let avatar = UIView()
        avatar.backgroundColor = UIColor(red: 0.99, green: 0.84, blue: 0.12, alpha: 1.0)
        avatar.layer.cornerRadius = 28
        avatar.translatesAutoresizingMaskIntoConstraints = false

        let initials = UILabel()
        initials.text = "AY"
        initials.font = .systemFont(ofSize: 20, weight: .black)
        initials.textAlignment = .center
        initials.translatesAutoresizingMaskIntoConstraints = false
        avatar.addSubview(initials)

        let nameLabel = UILabel()
        nameLabel.text = "Aryan Yadav"
        nameLabel.font = .systemFont(ofSize: 20, weight: .bold)

        let detailLabel = UILabel()
        detailLabel.text = "Blinkit Plus member • 2 saved addresses"
        detailLabel.font = .systemFont(ofSize: 13, weight: .medium)
        detailLabel.textColor = .darkGray

        let stack = UIStackView(arrangedSubviews: [nameLabel, detailLabel])
        stack.axis = .vertical
        stack.spacing = 6

        let row = UIStackView(arrangedSubviews: [avatar, stack])
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 14
        row.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(row)

        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            row.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            row.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            row.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16),

            avatar.widthAnchor.constraint(equalToConstant: 56),
            avatar.heightAnchor.constraint(equalToConstant: 56),
            initials.centerXAnchor.constraint(equalTo: avatar.centerXAnchor),
            initials.centerYAnchor.constraint(equalTo: avatar.centerYAnchor)
        ])

        return card
    }

    private func makeQuickActionsCard() -> UIView {
        let card = UIView()
        card.backgroundColor = .white
        card.layer.cornerRadius = 24

        let titles = ["Your addresses", "Saved payments", "Support", "About this clone"]
        let rows = UIStackView()
        rows.axis = .vertical
        rows.spacing = 14

        titles.forEach { title in
            let button = UIButton(type: .system)
            button.configuration = .plain()
            button.configuration?.title = title
            button.configuration?.image = UIImage(systemName: "chevron.right")
            button.configuration?.imagePlacement = .trailing
            button.configuration?.baseForegroundColor = .black
            button.contentHorizontalAlignment = .leading
            button.addTarget(self, action: #selector(showFeatureMessage(_:)), for: .touchUpInside)
            rows.addArrangedSubview(button)
        }

        rows.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(rows)

        NSLayoutConstraint.activate([
            rows.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            rows.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            rows.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            rows.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16)
        ])

        return card
    }

    private func makeEmptyState(symbol: String, title: String, message: String) -> UIView {
        let container = UIView()
        container.backgroundColor = .white
        container.layer.cornerRadius = 24

        let icon = UIImageView(image: UIImage(systemName: symbol))
        icon.tintColor = UIColor(red: 0.17, green: 0.62, blue: 0.18, alpha: 1.0)
        icon.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 34, weight: .bold)

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 20, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0

        let messageLabel = UILabel()
        messageLabel.text = message
        messageLabel.font = .systemFont(ofSize: 13, weight: .medium)
        messageLabel.textColor = .darkGray
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [icon, titleLabel, messageLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 14
        stack.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: container.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -24),
            stack.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -24)
        ])

        return container
    }

    private func makeAddButton(for item: ProductItem) -> UIView {
        let button = UIButton(type: .system)
        button.configuration = .filled()
        button.configuration?.title = "ADD"
        button.configuration?.baseBackgroundColor = UIColor(red: 0.15, green: 0.62, blue: 0.18, alpha: 1.0)
        button.configuration?.baseForegroundColor = .white
        button.configuration?.cornerStyle = .capsule
        button.accessibilityIdentifier = item.id
        button.addTarget(self, action: #selector(addProduct(_:)), for: .touchUpInside)
        button.addTarget(self, action: #selector(animateTap(_:)), for: [.touchDown, .touchDragEnter])
        button.addTarget(self, action: #selector(resetTapAnimation(_:)), for: [.touchUpInside, .touchCancel, .touchDragExit, .touchUpOutside])
        return button
    }

    private func makeQuantityControl(for item: ProductItem, quantity: Int) -> UIView {
        let minusButton = UIButton(type: .system)
        minusButton.configuration = .plain()
        minusButton.configuration?.title = "−"
        minusButton.configuration?.baseForegroundColor = .white
        minusButton.accessibilityIdentifier = item.id
        minusButton.addTarget(self, action: #selector(decreaseProduct(_:)), for: .touchUpInside)
        minusButton.addTarget(self, action: #selector(animateTap(_:)), for: [.touchDown, .touchDragEnter])
        minusButton.addTarget(self, action: #selector(resetTapAnimation(_:)), for: [.touchUpInside, .touchCancel, .touchDragExit, .touchUpOutside])

        let plusButton = UIButton(type: .system)
        plusButton.configuration = .plain()
        plusButton.configuration?.title = "+"
        plusButton.configuration?.baseForegroundColor = .white
        plusButton.accessibilityIdentifier = item.id
        plusButton.addTarget(self, action: #selector(addProduct(_:)), for: .touchUpInside)
        plusButton.addTarget(self, action: #selector(animateTap(_:)), for: [.touchDown, .touchDragEnter])
        plusButton.addTarget(self, action: #selector(resetTapAnimation(_:)), for: [.touchUpInside, .touchCancel, .touchDragExit, .touchUpOutside])

        let quantityLabel = UILabel()
        quantityLabel.text = "\(quantity)"
        quantityLabel.font = .systemFont(ofSize: 14, weight: .bold)
        quantityLabel.textColor = .white
        quantityLabel.textAlignment = .center

        let container = UIStackView(arrangedSubviews: [minusButton, quantityLabel, plusButton])
        container.axis = .horizontal
        container.alignment = .center
        container.spacing = 8
        container.backgroundColor = UIColor(red: 0.15, green: 0.62, blue: 0.18, alpha: 1.0)
        container.layer.cornerRadius = 16
        container.isLayoutMarginsRelativeArrangement = true
        container.layoutMargins = UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8)
        return container
    }

    private func pillLabel(text: String, backgroundColor: UIColor, textColor: UIColor) -> UILabel {
        let label = PaddingLabel()
        label.text = text
        label.font = .systemFont(ofSize: 11, weight: .bold)
        label.textColor = textColor
        label.backgroundColor = backgroundColor
        label.layer.cornerRadius = 10
        label.clipsToBounds = true
        label.insets = UIEdgeInsets(top: 5, left: 8, bottom: 5, right: 8)
        return label
    }

    private func product(with identifier: String?) -> ProductItem? {
        guard let identifier else { return nil }
        return products.first { $0.id == identifier }
    }

    @objc private func searchChanged() {
        searchText = searchField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        if selectedTab == .orders || selectedTab == .account {
            selectedTab = .home
        }
        renderContent()
    }

    @objc private func fillDemoSearch() {
        searchField.text = "milk"
        searchChanged()
    }

    @objc private func categoryTapped(_ sender: UIButton) {
        let category = categories[sender.tag].title
        selectedCategory = selectedCategory == category ? nil : category
        selectedTab = .categories
        renderContent()
    }

    @objc private func promoTapped(_ sender: UIButton) {
        selectedCategory = categories[sender.tag].title
        selectedTab = .categories
        renderContent()
    }

    @objc private func browseVegetables() {
        selectedCategory = "Vegetables"
        selectedTab = .categories
        renderContent()
    }

    @objc private func clearCategoryFilter() {
        selectedCategory = nil
        renderContent()
    }

    @objc private func addProduct(_ sender: UIButton) {
        guard let item = product(with: sender.accessibilityIdentifier) else { return }
        cart[item.id, default: 0] += 1
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        renderContent()
    }

    @objc private func decreaseProduct(_ sender: UIButton) {
        guard let item = product(with: sender.accessibilityIdentifier) else { return }
        let updatedQuantity = max(0, cart[item.id, default: 0] - 1)
        if updatedQuantity == 0 {
            cart[item.id] = nil
        } else {
            cart[item.id] = updatedQuantity
        }
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        renderContent()
    }

    @objc private func tabTapped(_ sender: UIButton) {
        selectedTab = Tab.allCases[sender.tag]
        renderContent()
    }

    @objc private func showOrdersTab() {
        selectedTab = .orders
        renderContent()
    }

    @objc private func showAccountTab() {
        selectedTab = .account
        renderContent()
    }

    @objc private func placeOrder() {
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        let alert = UIAlertController(
            title: "Order placed",
            message: "This clone now supports a basic cart flow. Basket cleared for the next order.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default) { [weak self] _ in
            self?.cart.removeAll()
            self?.selectedTab = .home
            self?.renderContent()
        })
        present(alert, animated: true)
    }

    @objc private func showFeatureMessage(_ sender: UIButton) {
        let title = sender.configuration?.title ?? "Feature"
        let alert = UIAlertController(
            title: title,
            message: "This area is stubbed for the clone, but the screen is interactive and navigable.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }

    @objc private func animateTap(_ sender: UIButton) {
        UIView.animate(withDuration: 0.12) {
            sender.transform = CGAffineTransform(scaleX: 0.94, y: 0.94)
        }
    }

    @objc private func resetTapAnimation(_ sender: UIButton) {
        UIView.animate(withDuration: 0.16) {
            sender.transform = .identity
        }
    }
}

private final class PaddingLabel: UILabel {
    var insets = UIEdgeInsets.zero

    override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: insets))
    }

    override var intrinsicContentSize: CGSize {
        let size = super.intrinsicContentSize
        return CGSize(
            width: size.width + insets.left + insets.right,
            height: size.height + insets.top + insets.bottom
        )
    }
}

private final class GradientView: UIView {
    private let gradientLayer = CAGradientLayer()

    init(colors: [UIColor]) {
        super.init(frame: .zero)
        gradientLayer.colors = colors.map(\.cgColor)
        gradientLayer.startPoint = CGPoint(x: 0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        layer.insertSublayer(gradientLayer, at: 0)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }
}
