//
//  f.swift
//  ProductV3
//
//  Created by Design on 19/8/26.
//

import UIKit

class ShopByCategorySectionCell: UITableViewCell {

    static let reuseID = "ShopByCategorySectionCell"

    private var items: [HomeItem] = []

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .bold)
        return label
    }()

    private let collectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 6
        layout.minimumLineSpacing = 6
        layout.sectionInset = .zero

        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.isScrollEnabled = false

        return collectionView
    }()

    private var collectionViewHeightConstraint: NSLayoutConstraint!

    private var itemSize: CGSize {
        let columns: CGFloat = 3
        let spacing: CGFloat = 6
        let sidePadding: CGFloat = 32   // 16 leading + 16 trailing from contentView

        let availableWidth = UIScreen.main.bounds.width - sidePadding - (spacing * (columns - 1))
        let itemWidth = floor(availableWidth / columns)

        return CGSize(width: itemWidth, height: itemWidth + 40)
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {

        contentView.backgroundColor = .white
        contentView.addSubview(titleLabel)
        contentView.addSubview(collectionView)

        collectionView.register(
            ShopByCategoryItemCell.self,
            forCellWithReuseIdentifier: ShopByCategoryItemCell.reuseID
        )

        collectionView.dataSource = self
        collectionView.delegate = self

        collectionViewHeightConstraint = collectionView.heightAnchor.constraint(equalToConstant: 300)

        NSLayoutConstraint.activate([

            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            collectionView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            collectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            collectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            collectionView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            collectionViewHeightConstraint
        ])
    }

    func configure(title: String?, items: [HomeItem]) {
        titleLabel.text = title ?? "Shop by category"
        self.items = items
        collectionView.reloadData()

        let columns: CGFloat = 3
        let lineSpacing: CGFloat = 6

        let rows = ceil(CGFloat(items.count) / columns)
        let totalHeight = (rows * itemSize.height) + ((rows - 1) * lineSpacing)

        collectionViewHeightConstraint.constant = max(totalHeight, 0)
    }
}

extension ShopByCategorySectionCell: UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return items.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: ShopByCategoryItemCell.reuseID,
            for: indexPath
        ) as! ShopByCategoryItemCell

        cell.configure(with: items[indexPath.item])
        return cell
    }
}

extension ShopByCategorySectionCell: UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView,
                         layout collectionViewLayout: UICollectionViewLayout,
                         sizeForItemAt indexPath: IndexPath) -> CGSize {

        return itemSize
    }
}


