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
    
    enum FilterType {
        case all
        case notDone
        case favorite
    }
    
    var currentFilter: FilterType = .all
    
    var shoppingDataList: [ShoppingData] = []
    var filteredList: [ShoppingData] = []
    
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
        return filteredList.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ListTableViewCell.identifier, for: indexPath) as! ListTableViewCell
        
        cell.stuffNameLabel.text = filteredList[indexPath.row].stuffName
        
        // MARK: 완료 목록 취소선 긋기
        if filteredList[indexPath.row].isDone == true {
            let cancelString = NSAttributedString(string: filteredList[indexPath.row].stuffName, attributes: [.strikethroughStyle: NSUnderlineStyle.single.rawValue, .strikethroughColor: UIColor.lightGray])
            
            cell.stuffNameLabel.attributedText = cancelString
            cell.stuffNameLabel.textColor = .lightGray
        } else {
            let normalString = NSAttributedString(string: filteredList[indexPath.row].stuffName, attributes: [.strikethroughStyle: 0])
            
            cell.stuffNameLabel.attributedText = normalString
            cell.stuffNameLabel.text = filteredList[indexPath.row].stuffName
            cell.stuffNameLabel.textColor = .black
        }
        
        if filteredList[indexPath.row].isDone == false {
            cell.doneButton.setImage(UIImage(systemName: "circle"), for: .normal)
            cell.doneButton.tintColor = .lightGray
        } else {
            cell.doneButton.setImage(UIImage(systemName: "checkmark.circle.fill"), for: .normal)
            cell.doneButton.tintColor = .accent
        }
        
        if filteredList[indexPath.row].isFavorite == false {
            cell.favoriteButton.setImage(UIImage(systemName: "star"), for: .normal)
            cell.favoriteButton.tintColor = .lightGray
        } else {
            cell.favoriteButton.setImage(UIImage(systemName: "star.fill"), for: .normal)
            cell.favoriteButton.tintColor = .accent
        }
        
        cell.dateLabel.text = generateDateFormat(date: filteredList[indexPath.row].date)
        
        cell.doneButton.tag = indexPath.row
        cell.doneButton.addTarget(self, action: #selector(doneButtonTapped), for: .touchUpInside)
        
        cell.favoriteButton.tag = indexPath.row
        cell.favoriteButton.addTarget(self, action: #selector(favoriteButtonTapped), for: .touchUpInside)
        
        // 기한 체크
        if Calendar.current.isDateInToday(filteredList[indexPath.row].date) {
            cell.dateOutLabel.isHidden = true
        } else if filteredList[indexPath.row].date < Date() {
            cell.dateOutLabel.isHidden = false
        } else {
            cell.dateOutLabel.isHidden = true
        }
        
        return cell
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return UITableView.automaticDimension
    }
    
    // MARK: 완료 버튼 기능
    @objc private func doneButtonTapped(_ sender: UIButton) {
        if shoppingDataList[sender.tag].isDone == true {
            shoppingDataList[sender.tag].isDone = false
            filteredList[sender.tag].isDone = false
            
            sender.setImage(UIImage(systemName: "circle"), for: .normal)
            sender.tintColor = .lightGray
        } else {
            shoppingDataList[sender.tag].isDone = true
            filteredList[sender.tag].isDone = true
            
            sender.setImage(UIImage(systemName: "checkmark.circle.fill"), for: .normal)
            sender.tintColor = .accent
        }
        
        let doneCount = filteredList.filter {
            $0.isDone
        }.count
        
        doneLabel.text = "\(doneCount)개"
        
        tableView.reloadData()
    }
    
    // MARK: 즐겨찾기 버튼 기능
    @objc private func favoriteButtonTapped(_ sender: UIButton) {
        if shoppingDataList[sender.tag].isFavorite == true {
            shoppingDataList[sender.tag].isFavorite = false
            filteredList[sender.tag].isFavorite = false
            
            sender.setImage(UIImage(systemName: "star"), for: .normal)
            sender.tintColor = .lightGray
        } else {
            shoppingDataList[sender.tag].isFavorite = true
            filteredList[sender.tag].isFavorite = true
            
            
            sender.setImage(UIImage(systemName: "star.fill"), for: .normal)
            sender.tintColor = .accent
        }
        
        tableView.reloadData()
    }
    
    // MARK: 스와이프해서 데이터, 셀 삭제
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        let itemToDelete = filteredList[indexPath.row]
        
        if editingStyle == .delete {
            filteredList.remove(at: indexPath.row)
            
            if let index = shoppingDataList.firstIndex(where: {
                $0.stuffName == itemToDelete.stuffName && $0.date == itemToDelete.date
            }) {
                shoppingDataList.remove(at: index)
            }
            
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
        
        switch currentFilter {
        case .favorite:
            let favoriteCount = self.filteredList.filter {
                $0.isFavorite
            }.count
            
            resultFilterLabel.text = "\(favoriteCount)개"
        case .all:
            resultFilterLabel.text = "\(self.filteredList.count)개"
        case .notDone:
            let notDoneCount = self.filteredList.filter {
                !$0.isDone
            }.count
            
            self.resultFilterLabel.text = "\(notDoneCount)개"
        }
        
        let doneCount = shoppingDataList.filter {
            $0.isDone
        }.count
        
        doneLabel.text = "\(doneCount)개"
        
        tableView.reloadData()
    }
    
    // MARK: Delete -> 삭제로 변경
    override func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "삭제"
    }
    
    // MARK: addTextField 완료 버튼 눌렀을 때 TableViewCell에 추가
    @IBAction func addTextFieldDidEndOnExit(_ sender: UITextField) {
        shoppingDataList.append(ShoppingData(stuffName: addTextField.text!, isFavorite: false, isDone: false))
        filteredList.append(ShoppingData(stuffName: addTextField.text!, isFavorite: false, isDone: false))
        
        resultFilterLabel.text = "\(filteredList.count)개"
        
        tableView.reloadData()
        
        addTextField.text?.removeAll()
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
    
    // MARK: 필터 기능 (* shoppingDataList를 어떻게 하면 계속 최신화를 시켜줄 지 고민)
    @IBAction func filterButtonTapped(_ sender: UIBarButtonItem) {
        let actionSheet = UIAlertController(title: "필터", message: "", preferredStyle: .actionSheet)
        
        let favorite = UIAlertAction(title: "즐겨찾기", style: .default) { _ in
            self.currentFilter = .favorite
            
//            let favoriteCount = self.shoppingDataList.filter {
//                $0.isFavorite
//            }.count
            
            if self.currentFilter == .favorite {
                self.filteredList = self.shoppingDataList.filter {
                    $0.isFavorite
                }
            }
            
            self.resultFilterLabel.text = "\(self.filteredList.count)개"
            self.tableView.reloadData()
        }
        
        let notDone = UIAlertAction(title: "미완료", style: .default) { _ in
            self.currentFilter = .notDone
            
//            let notDoneCount = self.shoppingDataList.filter {
//                !$0.isDone
//            }.count
            
            if self.currentFilter == .notDone {
                self.filteredList = self.shoppingDataList.filter {
                    !$0.isDone
                }
            }
            
            self.resultFilterLabel.text = "\(self.filteredList.count)개"
            self.tableView.reloadData()
        }
        
        let all = UIAlertAction(title: "전체 보기", style: .default) { _ in
            self.currentFilter = .all
            
            if self.currentFilter == .all {
                self.filteredList = self.shoppingDataList
            }
            
            self.resultFilterLabel.text = "\(self.filteredList.count)개"
            self.tableView.reloadData()
        }
        
        actionSheet.addAction(favorite)
        actionSheet.addAction(notDone)
        actionSheet.addAction(all)
        
        present(actionSheet, animated:  true)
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
