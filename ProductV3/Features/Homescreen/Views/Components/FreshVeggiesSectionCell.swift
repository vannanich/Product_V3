//
//  f.swift
//  ProductV3
//
//  Created by Design on 19/8/26.
//

import UIKit

class FreshVeggiesSectionCell: UITableViewCell {

    static let reuseID = "FreshVeggiesSectionCell"
    private var items: [HomeItem] = []

    private let titleLabel: UILabel = {

        let label = UILabel()

        label.translatesAutoresizingMaskIntoConstraints = false

        label.font = .systemFont(
            ofSize: 20,
            weight: .bold
        )

        return label
    }()


    private let collectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        // LEFT ↔ RIGHT
        layout.scrollDirection = .horizontal

        // Smaller gap between products
        layout.minimumInteritemSpacing = 8
        layout.minimumLineSpacing = 8

        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        collectionView.translatesAutoresizingMaskIntoConstraints = false

        collectionView.backgroundColor = .clear

        // Can swipe left/right
        collectionView.showsHorizontalScrollIndicator = false

        return collectionView
    }()


    override init(
        style: UITableViewCell.CellStyle,
        reuseIdentifier: String?
    ) {

        super.init(
            style: style,
            reuseIdentifier: reuseIdentifier
        )

        setupUI()
    }


    required init?(coder: NSCoder) {

        fatalError(
            "init(coder:) has not been implemented"
        )
    }


    private func setupUI() {

        contentView.backgroundColor = .white

        contentView.addSubview(titleLabel)

        contentView.addSubview(collectionView)

        collectionView.register(
            FreshVeggiesItemCell.self,
            forCellWithReuseIdentifier: FreshVeggiesItemCell.reuseID
        )

        collectionView.dataSource = self
        collectionView.delegate = self

        NSLayoutConstraint.activate([

            // Section title

            titleLabel.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 16
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 16
            ),

            titleLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),


            // Product collection

            collectionView.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor,
                constant: 12
            ),

            collectionView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 16
            ),

            collectionView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),

            collectionView.heightAnchor.constraint(
                equalToConstant: 220
            ),

            collectionView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -16
            )
        ])
    }
    func configure(title: String?, items: [HomeItem]) {

        titleLabel.text = title ?? "Fresh Veggies"
        self.items = items
        collectionView.reloadData()
    }
}
extension FreshVeggiesSectionCell: UICollectionViewDataSource {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return items.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: FreshVeggiesItemCell.reuseID,
            for: indexPath
        ) as! FreshVeggiesItemCell

        cell.configure(with: items[indexPath.item])

        return cell
    }
}
extension FreshVeggiesSectionCell:
    UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        return CGSize(
            width: 170,
            height: 260
        )
    }
}
