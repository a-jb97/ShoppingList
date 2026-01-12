//
//  ListTableViewCell.swift
//  ShoppingList
//
//  Created by 전민돌 on 1/9/26.
//

import UIKit

class ListTableViewCell: UITableViewCell {
    static let identifier = "ListTableViewCell"
    
    @IBOutlet var doneButton: UIButton!
    @IBOutlet var stuffNameLabel: UILabel!
    @IBOutlet var dateLabel: UILabel!
    @IBOutlet var dateOutLabel: UILabel!
    @IBOutlet var favoriteButton: UIButton!
    
    override func awakeFromNib() {
        doneButton.setImage(UIImage(systemName: "circle"), for: .normal)
        doneButton.tintColor = .lightGray
        
        favoriteButton.setImage(UIImage(systemName: "star"), for: .normal)
        favoriteButton.tintColor = .lightGray
    }
}
