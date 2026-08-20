//
//  SliderItemCell.swift
//  ProductV3
//
//  Created by Design on 19/8/26.
//

import UIKit

class SliderItemCell: UICollectionViewCell {

    static let reuseID = "SliderItemCell"

    private var imageTask: URLSessionDataTask?

    private let imageView: UIImageView = {

        let imageView = UIImageView()

        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true

        imageView.layer.cornerRadius = 12

        return imageView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)

        contentView.addSubview(imageView)

        NSLayoutConstraint.activate([

            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])

        imageView.backgroundColor = .systemGray5
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with item: HomeItem) {

        imageTask?.cancel()
        imageView.image = nil
        imageView.backgroundColor = .systemGray5

        guard let urlString = item.image, let url = URL(string: urlString) else {
            return
        }

        imageTask = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data = data, let image = UIImage(data: data) else { return }
            DispatchQueue.main.async {
                self?.imageView.image = image
                self?.imageView.backgroundColor = .clear
            }
        }
        imageTask?.resume()
    }
}
