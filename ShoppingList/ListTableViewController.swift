//
//  ListTableViewController.swift
//  ShoppingList
//
//  Created by 전민돌 on 1/9/26.
//

import UIKit

class ListTableViewController: UITableViewController {
    @IBOutlet var addTextField: UITextField!
    
    @IBOutlet var filterBackgroundView: UIView!
    @IBOutlet var resultFilterLabel: UILabel!
    
    @IBOutlet var doneBackgroundView: UIView!
    @IBOutlet var doneLabel: UILabel!
    
    var stuffList: [String] = ["오버핏 스트라이프 셔츠", "유기농 우유 1L", "러닝화", "맥세이프 충전기"]
    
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
        return stuffList.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: ListTableViewCell.identifier, for: indexPath) as! ListTableViewCell
        
        cell.stuffNameLabel.text = stuffList[indexPath.row]
        
        return cell
    }
    
    // MARK: 스와이프해서 데이터, 셀 삭제
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            stuffList.remove(at: indexPath.row)
            
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
    
    // MARK: Delete -> 삭제로 변경
    override func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "삭제"
    }
    
    // MARK: addTextField 완료 버튼 눌렀을 때 TableViewCell에 추가
    @IBAction func addTextFieldDidEndOnExit(_ sender: UITextField) {
        stuffList.append(addTextField.text!)
        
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
