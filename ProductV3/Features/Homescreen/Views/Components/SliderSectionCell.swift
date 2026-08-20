//
//  HomeSectionCell.swift
//  ProductV3
//
//  Created by Design on 19/8/26.
//

import UIKit

class SliderSectionCell: UITableViewCell {

    static let reuseID = "SliderSectionCell"
    private var items: [HomeItem] = []
    private let sliderCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12

        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        collectionView.translatesAutoresizingMaskIntoConstraints = false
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

        setupView()
        setupCollectionView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {

        contentView.addSubview(sliderCollectionView)

        NSLayoutConstraint.activate([

            sliderCollectionView.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 12
            ),

            sliderCollectionView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 16
            ),

            sliderCollectionView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),

            sliderCollectionView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -12
            ),

            sliderCollectionView.heightAnchor.constraint(
                equalToConstant: 180
            )
        ])
    }

    private func setupCollectionView() {

        sliderCollectionView.dataSource = self
        sliderCollectionView.delegate = self

        sliderCollectionView.register(
            SliderItemCell.self,
            forCellWithReuseIdentifier: SliderItemCell.reuseID
        )
    }

    func configure(items: [HomeItem]) {
        self.items = items
        sliderCollectionView.reloadData()
    }
}
extension SliderSectionCell:
    UICollectionViewDataSource,
    UICollectionViewDelegateFlowLayout {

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
            withReuseIdentifier: SliderItemCell.reuseID,
            for: indexPath
        ) as! SliderItemCell

        cell.configure(with: items[indexPath.item])

        return cell
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        let peekAmount: CGFloat = 30
//        let width = collectionView.bounds.width - peekAmount

        return CGSize(
            width: 220,
            height: 180
        )
    }
}
