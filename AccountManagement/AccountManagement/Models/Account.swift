

import Foundation
import SwiftData

@Model
class Account {

    var id: UUID
    var accountName: String
    var accountNumber: Int
    var balance: Double
    var accountType: String

    init(
        accountName: String,
        accountNumber: Int,
        balance: Double,
        accountType: String
    ) {
        self.id = UUID()
        self.accountName = accountName
        self.accountNumber = accountNumber
        self.balance = balance
        self.accountType = accountType
    }
}
