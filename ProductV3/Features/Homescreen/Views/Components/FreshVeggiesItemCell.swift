//
//  FreshveggiiItemcell.swift
//  ProductV3
//
//  Created by Design on 19/8/26.
//

import UIKit

class FreshVeggiesItemCell: UICollectionViewCell {

    static let reuseID = "FreshVeggiesItemCell"

    private var imageTask: URLSessionDataTask?

    private let imageView: UIImageView = {

        let imageView = UIImageView()

        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true

        imageView.layer.cornerRadius = 12

        return imageView
    }()

    private let nameLabel: UILabel = {

        let label = UILabel()

        label.translatesAutoresizingMaskIntoConstraints = false

        label.font = .systemFont(
            ofSize: 14,
            weight: .semibold
        )

        label.numberOfLines = 2

        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)

        contentView.addSubview(imageView)
        contentView.addSubview(nameLabel)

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

            imageView.heightAnchor.constraint(
                equalToConstant: 160
            ),

            nameLabel.topAnchor.constraint(
                equalTo: imageView.bottomAnchor,
                constant: 6
            ),

            nameLabel.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor
            ),

            nameLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor
            ),

            nameLabel.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor
            )
        ])

        imageView.backgroundColor = .systemGray5
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with item: HomeItem) {

        nameLabel.text = item.title

        imageTask?.cancel()
        imageView.image = nil

        guard let urlString = item.image, let url = URL(string: urlString) else {
            return
        }

        imageTask = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in

            guard let data = data, let image = UIImage(data: data) else {
                return
            }

            DispatchQueue.main.async {
                self?.imageView.image = image
            }
        }

        imageTask?.resume()
    }
}
