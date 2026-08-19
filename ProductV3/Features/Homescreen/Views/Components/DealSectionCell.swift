//
//  DealSectionCell.swift
//  ProductV3
//

import UIKit

class DealSectionCell: UITableViewCell {

    static let reuseID = "DealSectionCell"

    private var items: [HomeItem] = []
    private let titleLabel: UILabel = {

        let label = UILabel()

        label.translatesAutoresizingMaskIntoConstraints = false

        label.font = .systemFont(
            ofSize: 20,
            weight: .bold
        )

        label.numberOfLines = 1

        return label
    }()


    // MARK: - Collection View

    private let collectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 12

        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        collectionView.translatesAutoresizingMaskIntoConstraints = false

        collectionView.backgroundColor = .clear

        collectionView.showsVerticalScrollIndicator = false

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

        fatalError(
            "init(coder:) has not been implemented"
        )
    }


    // MARK: - Setup UI

    private func setupUI() {

        contentView.backgroundColor = .white

        contentView.addSubview(titleLabel)

        contentView.addSubview(collectionView)


        // IMPORTANT:
        // Register DealCell, NOT DealSectionCell

        collectionView.register(
            DealCell.self,
            forCellWithReuseIdentifier: DealCell.reuseID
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


            // Collection view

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
                equalToConstant: 3 * 205 + 2 * 12
            ),

            collectionView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -16
            )
        ])
    }


    func configure(
        title: String?,
        items: [HomeItem]
    ) {
        titleLabel.text = title ?? "Best Deals"
        self.items = items
        collectionView.reloadData()
    }
}


// MARK: - UICollectionViewDataSource

extension DealSectionCell: UICollectionViewDataSource {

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
            withReuseIdentifier: DealCell.reuseID,
            for: indexPath
        ) as! DealCell


        let item = items[indexPath.item]


        cell.configure(
            with: item
        )


        return cell
    }
}


// MARK: - UICollectionViewDelegateFlowLayout

extension DealSectionCell:
    UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        let spacing: CGFloat = 12

        let width = (
            collectionView.bounds.width - spacing
        ) / 2

        return CGSize(
            width: width,
            height: 205
        )
    }
}
