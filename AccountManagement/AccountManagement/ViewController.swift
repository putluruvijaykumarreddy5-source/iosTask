import UIKit

class ViewController : UIViewController {
    
    
    let accountViewModel = AccountViewModel()
    let headingLabel  = UILabel()
    let balanceLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemCyan
        dasboard()
        print("Hey hi")
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateTotalBalance()
    }
    func dasboard() {
       
        headingLabel.text = "Account Management"
        headingLabel.font = .boldSystemFont(ofSize: 26)
        headingLabel.frame  = CGRect(x: 20, y: 150, width: 350, height: 40)
        view.addSubview(headingLabel)
        
        
//        balanceLabel.text = "Total Balance: 0.00"
        balanceLabel.font = .boldSystemFont(ofSize: 20)
        balanceLabel.frame = CGRect(x: 20, y: 160, width: 350, height: 40)
        view.addSubview(balanceLabel)
        
        
        createButton(title: "Create Account",y: 240, action: #selector(createAccount))
        createButton(title: "View all accounts",y: 310,action: #selector(viewAllAccounts))
        createButton(title: "Update Account",y: 380,action: #selector(updateAccount))
        createButton(title: "Delete Account",y: 450,action: #selector(deleteAccount))
        createButton(title: "Refresh Balance",y: 520,action: #selector(refreshBalance))
    
    }
    
    func createButton(title: String,y: CGFloat,action: Selector){

        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 18)
        button.frame = CGRect(x: 30,y: y,width:330,height: 50)
        button.layer.cornerRadius = 10
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.addTarget(self,action: action,for:.touchUpInside)
        view.addSubview(button)
    }


    func updateTotalBalance() {
        do {
            let total = try
            accountViewModel.calculateTotalBalance()
//            balanceLabel.text = String(format: "Total Balance: 0.00",total)
        }
        catch {
            balanceLabel.text = "Total Balance: Error"
        }
    }
    
    @objc func createAccount() {
        let screen = AccountOperations(mode: "Create")
        present(screen, animated: true)
    }
    @objc func viewAllAccounts() {
        let screen = AccountOperations(mode: "View")
        present(screen, animated: true)
    }
    @objc func updateAccount() {
        let screen = AccountOperations(mode:
                                        "Update")
        present(screen, animated: true)
    }
    
    @objc func deleteAccount() {
        let screen = AccountOperations(mode: "Delete")
        present(screen, animated: true)
    }

    @objc func refreshBalance() {
        updateTotalBalance()
    }

}
