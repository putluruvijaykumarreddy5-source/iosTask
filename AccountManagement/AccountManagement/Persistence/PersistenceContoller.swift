//
//  PersistenceContoller.swift
//  AccountManagement
//
//  Created by KITS on 22/12/26.
//

import Foundation
import SwiftData

class PersistenceContoller {
    static let shared = PersistenceContoller()
    let container: ModelContainer
    private init() {
        do {
            container = try ModelContainer(for: Account.self)
        }
        catch {
            fatalError("Database Creation failed: \(error)")
        }
    }
}
