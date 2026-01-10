//
//  ListTableViewController.swift
//  ShoppingList
//
//  Created by 전민돌 on 1/9/26.
//

import UIKit

// MARK: 쇼핑 리스트 데이터 구조체
struct ShoppingData {
    var stuffName: String
    let date: Date = Date()
    var isFavorite: Bool
    var isDone: Bool
}

class ListTableViewController: UITableViewController {
    @IBOutlet var addTextField: UITextField!
    
    @IBOutlet var filterBackgroundView: UIView!
    @IBOutlet var resultFilterLabel: UILabel!
    
    @IBOutlet var doneBackgroundView: UIView!
    @IBOutlet var doneLabel: UILabel!
    
    var shoppingDataList: [
        ShoppingData] = [
            ShoppingData(stuffName: "오버핏 스트라이프 셔츠", isFavorite: false, isDone: false),
            ShoppingData(stuffName: "맥세이프 충전기", isFavorite: false, isDone: false)
        ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpperViewUI()

        tableView.rowHeight = UITableView.automaticDimension
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        
        return "쇼핑 리스트"
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return shoppingDataList.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: ListTableViewCell.identifier, for: indexPath) as! ListTableViewCell
        
        cell.stuffNameLabel.text = shoppingDataList[indexPath.row].stuffName
        // MARK: 완료 목록 취소선 긋기
        if shoppingDataList[indexPath.row].isDone == true {
            let cancelString = NSAttributedString(string: shoppingDataList[indexPath.row].stuffName, attributes: [.strikethroughStyle: NSUnderlineStyle.single.rawValue, .strikethroughColor: UIColor.lightGray])
            
            cell.stuffNameLabel.attributedText = cancelString
            cell.stuffNameLabel.textColor = .lightGray
        } else {
            let normalString = NSAttributedString(string: shoppingDataList[indexPath.row].stuffName, attributes: [.strikethroughStyle: 0])
            
            cell.stuffNameLabel.attributedText = normalString
            cell.stuffNameLabel.text = shoppingDataList[indexPath.row].stuffName
            cell.stuffNameLabel.textColor = .black
        }
        
        cell.dateLabel.text = generateDateFormat(date: shoppingDataList[indexPath.row].date)
        
        cell.doneButton.tag = indexPath.row
        cell.doneButton.addTarget(self, action: #selector(doneButtonTapped), for: .touchUpInside)
        
        cell.favoriteButton.tag = indexPath.row
        cell.favoriteButton.addTarget(self, action: #selector(favoriteButtonTapped), for: .touchUpInside)
        
        return cell
    }
    
    // MARK: 완료 버튼 기능 메서드
    @objc private func doneButtonTapped(_ sender: UIButton) {
        if shoppingDataList[sender.tag].isDone == true {
            shoppingDataList[sender.tag].isDone = false
            
            sender.setImage(UIImage(systemName: "circle"), for: .normal)
            sender.tintColor = .lightGray
        } else {
            shoppingDataList[sender.tag].isDone = true
            
            sender.setImage(UIImage(systemName: "checkmark.circle.fill"), for: .normal)
            sender.tintColor = .accent
        }
        
        print(shoppingDataList[sender.tag].isDone)
        
        tableView.reloadData()
    }
    
    // MARK: 즐겨찾기 버튼 기능 메서드
    @objc private func favoriteButtonTapped(_ sender: UIButton) {
        if shoppingDataList[sender.tag].isFavorite == true {
            shoppingDataList[sender.tag].isFavorite = false
            
            sender.setImage(UIImage(systemName: "star"), for: .normal)
            sender.tintColor = .lightGray
        } else {
            shoppingDataList[sender.tag].isFavorite = true
            
            sender.setImage(UIImage(systemName: "star.fill"), for: .normal)
            sender.tintColor = .accent
        }
        
        print(shoppingDataList[sender.tag].isFavorite)
        
        tableView.reloadData()
    }
    
    
    // MARK: 스와이프해서 데이터, 셀 삭제
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            shoppingDataList.remove(at: indexPath.row)
            
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
    
    // MARK: Delete -> 삭제로 변경
    override func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "삭제"
    }
    
    // MARK: addTextField 완료 버튼 눌렀을 때 TableViewCell에 추가
    @IBAction func addTextFieldDidEndOnExit(_ sender: UITextField) {
        shoppingDataList.append(ShoppingData(stuffName: addTextField.text!, isFavorite: false, isDone: false))
        
        addTextField.text?.removeAll()
        
        tableView.reloadData()
    }
    
    // MARK: View 터치 시 키보드 내려가기
    @IBAction func tapGestureRecognizer(_ sender: UITapGestureRecognizer) {
        view.endEditing(true)
    }
    
    // MARK: 위쪽 View UI 설정
    private func setUpperViewUI() {
        addTextField.clipsToBounds = true
        addTextField.layer.cornerRadius = 15
        
        filterBackgroundView.layer.cornerRadius = 15
        doneBackgroundView.layer.cornerRadius = 15
    }
    
    // MARK: 닉네임 수정
    @IBAction func nicknameChangeBarButton(_ sender: UIBarButtonItem) {
        let vc = storyboard?.instantiateViewController(identifier: "ChangeNicknameViewController") as! ChangeNicknameViewController
        
        vc.title = "닉네임 수정"
        
        vc.changedNickname = { [weak self] nickname in
            self?.title = "\(nickname)님의 쇼핑 목록"
        }
        
        navigationController?.pushViewController(vc, animated: true)
    }
    
    // MARK: DateFormatter로 날짜 형식 변환
    private func generateDateFormat(date: Date) -> String {
        let format = DateFormatter()
        
        format.dateFormat = "yy.MM.dd"
        
        return format.string(from: date)
    }
}
