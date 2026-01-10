//
//  ChangeNicknameViewController.swift
//  ShoppingList
//
//  Created by 전민돌 on 1/9/26.
//

import UIKit

class ChangeNicknameViewController: UIViewController {
    @IBOutlet var nicknameTextField: UITextField!
    
    var changedNickname: ((String) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        nicknameTextField.clipsToBounds = true
        nicknameTextField.layer.cornerRadius = nicknameTextField.frame.height / 2
    }
    
    @IBAction func nicknameTextFieldDidEndOnExit(_ sender: UITextField) {
        view.endEditing(true)
    }
    
    @IBAction func doneBarButtonTapped(_ sender: UIBarButtonItem) {
        guard let nickname = nicknameTextField.text else { return }
        
        changedNickname?(nickname)
        
        navigationController?.popViewController(animated: true)
    }
}
