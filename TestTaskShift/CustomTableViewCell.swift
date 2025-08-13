//
//  CustomTableViewCell.swift
//  TestTaskShift
//
//  Created by Дарья on 13.08.2025.
//

import SnapKit
import UIKit

class CustomTableViewCell: UITableViewCell {
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .systemGray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with product: Product) {
        titleLabel.text = product.title
        priceLabel.text = String(format: "$ %.2f", product.price)
    }
    
}

// MARK: - Setup Views and Constraints
private extension CustomTableViewCell {
    func setupViews() {
        contentView.addSubview(titleLabel)
        contentView.addSubview(priceLabel)
    }
    
    func setupConstraints() {
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(contentView).offset(Layout.verticalSpacing)
            make.leading.trailing.equalTo(contentView).inset(Layout.horizontalInset)
        }
        
        priceLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(Layout.verticalSpacing)
            make.leading.trailing.equalTo(contentView).inset(Layout.horizontalInset)
            make.bottom.lessThanOrEqualTo(contentView).inset(Layout.verticalSpacing)
        }
        
    }
    
}
