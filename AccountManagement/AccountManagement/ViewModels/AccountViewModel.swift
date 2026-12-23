
import Foundation
import SwiftData

@MainActor
class AccountViewModel {

    let context = PersistenceContoller.shared.container.mainContext

    func createAccount(accountName: String,accountNumber: Int,balance: Double,accountType: String) throws {

        let accounts = try fetchAccounts()
        guard !accounts.contains(where: {
            $0.accountNumber == accountNumber})
                else {
            throw AccountError.duplicateAccount
        }
        let account = Account(accountName: accountName,accountNumber: accountNumber,balance: balance,accountType: accountType)
        context.insert(account)
        try context.save()
    }



    func fetchAccounts() throws -> [Account] {
        
        let accounts = try context.fetch(FetchDescriptor<Account>())
        return accounts
    }

    func updateAccount(accountNumber: Int,accountName: String,balance: Double,accountType: String) throws {
        let accounts = try fetchAccounts()
        guard let account = accounts.first(where: {
            $0.accountNumber == accountNumber})
        else {
            throw AccountError.accountNotFound
        }
        account.accountName = accountName
        account.balance = balance
        account.accountType = accountType
        try context.save()
    }

 

    func deleteAccount(accountNumber: Int) throws {

        let accounts = try fetchAccounts()
        guard let account = accounts.first(where: {
            $0.accountNumber == accountNumber})
        else {
            throw AccountError.accountNotFound
        }
        context.delete(account)
        try context.save()
    }
    
    
    func calculateTotalBalance() throws -> Double {
        let accounts = try fetchAccounts()
        let total = accounts.reduce(0.0) {
            $0 + $1.balance
        }
        return total
    }
}


enum AccountError: LocalizedError {
    case duplicateAccount
    case accountNotFound
    var errorDescription: String? {
        switch self {
        case .duplicateAccount:
            return "Account number already exists."
        case .accountNotFound:
            return "Account not found."
        }
    }
}

