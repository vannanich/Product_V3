//
//  Untitled.swift
//  ProductV3
//
//  Created by Design on 20/8/26.
//

import UIKit

class SpecialSelectionsSectionCell: UITableViewCell {

    static let reuseID = "SpecialSelectionsSectionCell"

    private var items: [HomeItem] = []

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 22, weight: .semibold)
        label.textColor = .darkGray
        label.numberOfLines = 1
        return label
    }()

    private let seeAllButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitleColor(.systemGreen, for: .normal)
        button.titleLabel?.font = .systemFont(
            ofSize: 16,
            weight: .semibold
        )
        return button
    }()

    private let collectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 12
        layout.minimumLineSpacing = 12

        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .white
        collectionView.isScrollEnabled = false

        return collectionView
    }()

    // MARK: - Init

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
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupUI() {

        selectionStyle = .none

        contentView.addSubview(titleLabel)
        contentView.addSubview(seeAllButton)
        contentView.addSubview(collectionView)

        collectionView.dataSource = self
        collectionView.delegate = self

        collectionView.register(
            SpecialSelectionItemCell.self,
            forCellWithReuseIdentifier:
                SpecialSelectionItemCell.reuseID
        )

        NSLayoutConstraint.activate([

            // Header title
            titleLabel.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 12
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 12
            ),

            // See All
            seeAllButton.centerYAnchor.constraint(
                equalTo: titleLabel.centerYAnchor
            ),

            seeAllButton.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -12
            ),

            // Collection View
            collectionView.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor,
                constant: 12
            ),

            collectionView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 12
            ),

            collectionView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -12
            ),

            collectionView.heightAnchor.constraint(
                equalToConstant: 342
            ),

            collectionView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -12
            )
        ])
    }

    // MARK: - Configure

    func configure(
        title: String?,
        items: [HomeItem]
    ) {

        titleLabel.text =
            title ?? "Special Selections made for you"

        self.items = items

        collectionView.reloadData()
    }
}


// MARK: - UICollectionViewDataSource

extension SpecialSelectionsSectionCell:
    UICollectionViewDataSource {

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
            withReuseIdentifier:
                SpecialSelectionItemCell.reuseID,
            for: indexPath
        ) as! SpecialSelectionItemCell

        cell.configure(
            with: items[indexPath.item]
        )

        return cell
    }
}


// MARK: - UICollectionViewDelegateFlowLayout

extension SpecialSelectionsSectionCell:
    UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        let spacing: CGFloat = 12

        let width =
            (collectionView.bounds.width - (spacing * 2)) / 3

        return CGSize(
            width: width,
            height: 165
        )
    }
}
