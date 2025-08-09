//
//  ViewController.swift
//  SpendingTracker
//
//  Created by Swan Htet Aung on 9/8/25.
//

import UIKit

struct Transaction {
    var emoji: String
    var title: String
    var amount: Double
}

var transactions: [Transaction] = []

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var expenseLabel: UILabel!
    @IBOutlet weak var incomeLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        let t1 = Transaction(emoji: "✈️", title: "Flight Ticket", amount: -2500)
        transactions.append(t1)
        let t2 = Transaction(emoji: "⚡️", title: "Electricity Bill", amount: -1250)
        transactions.append(t2)
        let t3 = Transaction(emoji: "💰", title: "Salary", amount: 50000)
        transactions.append(t3)
        
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        print(transactions.count)
        return transactions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        print("table cell working")
        let transaction = transactions[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "transaction") as! TransactionCell
        cell.emojiLabel.text = transaction.emoji
        cell.titleLabel.text = transaction.title
        cell.amountLabel.text = String(transaction.amount)
        
        return cell
        
    }


}

