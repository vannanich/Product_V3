//
//  Untitled.swift
//  ProductV3
//
//  Created by Design on 20/8/26.
//

import UIKit

class SpecialSelectionItemCell: UICollectionViewCell {

    static let reuseID = "SpecialSelectionItemCell"

    private let imageView: UIImageView = {

        let imageView = UIImageView()

        imageView.translatesAutoresizingMaskIntoConstraints = false

        imageView.contentMode = .scaleAspectFill

        imageView.clipsToBounds = true

        imageView.layer.cornerRadius = 14

        imageView.backgroundColor = .systemGray6

        return imageView
    }()

    private let titleLabel: UILabel = {

        let label = UILabel()

        label.translatesAutoresizingMaskIntoConstraints = false

        label.textColor = .white

        label.font = .systemFont(
            ofSize: 15,
            weight: .semibold
        )

        label.textAlignment = .center

        label.numberOfLines = 2

        return label
    }()

    override init(frame: CGRect) {

        super.init(frame: frame)

        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {

        contentView.addSubview(imageView)
        contentView.addSubview(titleLabel)

        NSLayoutConstraint.activate([

            imageView.topAnchor.constraint(
                equalTo: contentView.topAnchor
            ),

            imageView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor
            ),

            imageView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor
            ),

            imageView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 8
            ),

            titleLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -8
            ),

            titleLabel.centerYAnchor.constraint(
                equalTo: contentView.centerYAnchor
            )
        ])
    }

    // MARK: - Configure

    func configure(with item: HomeItem) {

        titleLabel.text = item.title

        imageView.image = nil

        guard let imageString = item.image,
              let url = URL(string: imageString)
        else {
            return
        }

        URLSession.shared.dataTask(
            with: url
        ) { [weak self] data, _, _ in

            guard let data = data,
                  let image = UIImage(data: data)
            else {
                return
            }

            DispatchQueue.main.async {

                self?.imageView.image = image
            }

        }.resume()
    }
}
