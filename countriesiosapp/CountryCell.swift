//
//  CountryCell.swift
//  countriesiosapp
//
//  Created by priyanshi singaram on 9/25/25.
//

import UIKit

final class CountryCell: UITableViewCell {
    static let identifier = "CountryCell"
    
    private let titleLabel = UILabel()
    private let codeLabel = UILabel()
    private let capitalLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        titleLabel.font = UIFont.preferredFont(forTextStyle: .body)
        codeLabel.font = UIFont.preferredFont(forTextStyle: .subheadline)
        capitalLabel.font = UIFont.preferredFont(forTextStyle: .footnote)
        
        titleLabel.adjustsFontForContentSizeCategory = true
        codeLabel.adjustsFontForContentSizeCategory = true
        capitalLabel.adjustsFontForContentSizeCategory = true
        
        let hStack = UIStackView(arrangedSubviews: [titleLabel, codeLabel])
        hStack.axis = .horizontal
        hStack.distribution = .equalSpacing
        
        let vStack = UIStackView(arrangedSubviews: [hStack, capitalLabel])
        vStack.axis = .vertical
        vStack.spacing = 4
        
        contentView.addSubview(vStack)
        vStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            vStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            vStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            vStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            vStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    func configure(with country: Country) {
        titleLabel.text = "\(country.name), \(country.region)"
        codeLabel.text = country.code
        capitalLabel.text = country.capital
    }
}

