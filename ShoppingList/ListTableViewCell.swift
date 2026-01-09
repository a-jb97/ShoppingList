//
//  ListTableViewCell.swift
//  ShoppingList
//
//  Created by 전민돌 on 1/9/26.
//

import UIKit

class ListTableViewCell: UITableViewCell {
    static let identifier = "ListTableViewCell"
    
    @IBOutlet var checkButton: UIButton!
    @IBOutlet var stuffNameLabel: UILabel!
    @IBOutlet var dateLabel: UILabel!
    @IBOutlet var favoriteButton: UIButton!
    
    override func awakeFromNib() {
        checkButton.setImage(UIImage(systemName: "circle"), for: .normal)
        checkButton.tintColor = .lightGray
        
        favoriteButton.setImage(UIImage(systemName: "star"), for: .normal)
        favoriteButton.tintColor = .lightGray
    }
}
