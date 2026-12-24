
import UIKit

class AccountOperations: UIViewController {

    let viewModel = AccountViewModel()
    var mode: String = ""
    let titleLabel = UILabel()
    let numberField = UITextField()
    let nameField = UITextField()
    let balanceField = UITextField()
    let accountTypeControl = UISegmentedControl(items: ["Savings", "Current"])
    let saveButton = UIButton(type: .system)
    let cancelButton = UIButton(type: .system)
    var accountListShown = false

    
    init(mode: String) {
        self.mode = mode
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        setupUI()
    }
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if mode == "View" && !accountListShown {
            accountListShown = true
            viewAllAccounts()
        }
    }

    func setupUI() {
         print("Setup changes made by shama")
        print("anything")
        if mode == "Create" {
            titleLabel.text = "Create Account"
            saveButton.setTitle("Create Account", for: .normal)
        } else if mode == "Update" {
            titleLabel.text = "Update Account"
            saveButton.setTitle("Update Account", for: .normal)
        } else if mode == "Delete" {
            titleLabel.text = "Delete Account"
            saveButton.setTitle("Delete Account", for: .normal)

            nameField.isHidden = true
            balanceField.isHidden = true
            accountTypeControl.isHidden = true
        } else {
            titleLabel.text = "View Accounts"
            saveButton.isHidden = true
            numberField.isHidden = true
            nameField.isHidden = true
            balanceField.isHidden = true
            accountTypeControl.isHidden = true
        }

        titleLabel.font = .boldSystemFont(ofSize: 26)
        titleLabel.textAlignment = .center

        numberField.placeholder = "Account Number"
        numberField.borderStyle = .roundedRect
        numberField.keyboardType = .numberPad

        nameField.placeholder = "Account Name"
        nameField.borderStyle = .roundedRect

        balanceField.placeholder = "Account Balance"
        balanceField.borderStyle = .roundedRect
        balanceField.keyboardType = .decimalPad

        accountTypeControl.selectedSegmentIndex = 0

        saveButton.backgroundColor = .systemBlue
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.layer.cornerRadius = 10
        cancelButton.setTitle("Cancel", for: .normal)
        saveButton.addTarget(self,action: #selector(buttonTapped),for: .touchUpInside)
        cancelButton.addTarget(self,action: #selector(cancelScreen),for: .touchUpInside)

        let stackView = UIStackView(arrangedSubviews: [
            titleLabel,numberField,nameField,balanceField,accountTypeControl,saveButton,cancelButton])

        stackView.axis = .vertical
        stackView.spacing = 18
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)

        NSLayoutConstraint.activate([stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 25), stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -25),stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),saveButton.heightAnchor.constraint(equalToConstant: 45)])
    }
    @objc func buttonTapped() {
        if mode == "Create" {
            createAccount()
        } else if mode == "Update" {
            updateAccount()
        } else if mode == "Delete" {
            deleteAccount()
        }
    }

    func validateAccountDetails() -> Bool {
        guard let numberText = numberField.text,
              let number = Int(numberText),
              number > 0 else {
            showMessage(title: "Invalid Account Number",message: "Enter a valid positive account number.")
            return false
        }
        
        
        guard let name = nameField.text,!name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            showMessage(title: "Invalid Name",message: "Account name cannot be empty.")
            return false
        }

        guard let balanceText = balanceField.text,
              let balance = Double(balanceText),
              balance.isFinite,
              balance >= 0 else {

            showMessage(title: "Invalid Balance",message: "Enter a valid non-negative balance.")
            return false
        }
        return true
    }


    func createAccount() {
        if validateAccountDetails() {
            let number = Int(numberField.text!)!
            let name = nameField.text!
            let balance = Double(balanceField.text!)!
            let type = accountTypeControl.selectedSegmentIndex == 0 ? "Savings": "Current"

            do {
                try viewModel.createAccount(accountName: name,accountNumber: number,balance: balance,accountType: type)

                showMessage(title: "Success",message: "Account created successfully.",closeScreen: true)
            }
            catch {
                showMessage(title: "Error",message: error.localizedDescription)
            }
        }
    }
    
    
    func viewAllAccounts() {
        do {
            let accounts = try viewModel.fetchAccounts()
            if accounts.isEmpty {
                showMessage(title: "Accounts",message: "No accounts found.")
            }
            else{
                var message = ""
                for account in accounts {
                    message += """
                    Account Name: \(account.accountName) Account Number: \(account.accountNumber) Balance: ₹\(account.balance)
                    Account Type: \(account.accountType)
                    """
                }
                showMessage(title: "All Accounts",message: message)
            }

        }
        catch {
            showMessage(title: "Error",message: error.localizedDescription)
        }
    }

   

    func updateAccount() {

        if validateAccountDetails() {
            let number = Int(numberField.text!)!
            let name = nameField.text!
            let balance = Double(balanceField.text!)!
            let type = accountTypeControl.selectedSegmentIndex == 0 ? "Savings" : "Current"

            do {
                try viewModel.updateAccount(accountNumber: number,accountName: name,balance: balance,accountType: type)
                showMessage(title: "Success",message: "Account updated successfully.",closeScreen: true)
            }
            catch {
                showMessage(title: "Error",message: error.localizedDescription)
            }
        }
    }

    func deleteAccount() {
        guard let numberText = numberField.text,
              let number = Int(numberText),number > 0 else {
            showMessage(title: "Invalid Number",message: "Enter a valid account number.")
            return
        }
        let alert = UIAlertController(title: "Confirm Delete",message: "Do you want to delete this account?",preferredStyle: .alert)

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in
            
            do {
                try self.viewModel.deleteAccount(accountNumber: number)
                self.showMessage(title: "Success",message: "Account deleted successfully.",closeScreen: true)
            }
            catch {
                self.showMessage(title: "Error",message: error.localizedDescription)}})
        present(alert, animated: true)
    }


    func showMessage(title: String,message: String,closeScreen: Bool = false){
        
        let alert = UIAlertController(title: title,message: message,preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
                if closeScreen {
                    self.dismiss(animated: true)}})
        present(alert, animated: true)
    }


    @objc func cancelScreen() {
        dismiss(animated: true)
    }
}

