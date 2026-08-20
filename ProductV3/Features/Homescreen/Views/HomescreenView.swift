//
//  HomescreenView.swift
//  ProductV3
//
//  Created by Design on 18/8/26.
//


import UIKit

class HomescreenView: UIView {

    let tableView = UITableView()

    override init(frame: CGRect) {
        super.init(frame: frame)

        setupTableView()
        registerCells()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupTableView() {

        backgroundColor = .white

        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .white
        tableView.separatorStyle = .none

        addSubview(tableView)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: topAnchor),
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    private func registerCells() {

        tableView.register(
            SliderSectionCell.self,
            forCellReuseIdentifier: SliderSectionCell.reuseID
        )

        tableView.register(
            DealSectionCell.self,
            forCellReuseIdentifier: DealSectionCell.reuseID
        )

        tableView.register(
            FreshVeggiesSectionCell.self,
            forCellReuseIdentifier: FreshVeggiesSectionCell.reuseID
        )

        tableView.register(
            ShopByCategorySectionCell.self,
            forCellReuseIdentifier: ShopByCategorySectionCell.reuseID
        )

        tableView.register(
            PartnerSectionCell.self,
            forCellReuseIdentifier: PartnerSectionCell.reuseID
        )

        tableView.register(
            SpecialSelectionsSectionCell.self,
            forCellReuseIdentifier: SpecialSelectionsSectionCell.reuseID
        )
    }
}
