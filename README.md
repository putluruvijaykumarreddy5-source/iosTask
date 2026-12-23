# Account Management iOS Application

## 📱 Project Overview

The **Account Management Application** is an iOS application developed using Swift and UIKit. It allows users to create, view, update, and delete bank accounts while managing account details and balances.

The application follows the **MVVM (Model-View-ViewModel) architecture** to separate business logic, UI components, and data management. It uses SwiftData for local data persistence.

## 🚀 Features

- **Create Account:** Create a new account with account name, account number, initial balance, and account type.
- **View Accounts:** Display all created accounts.
- **Update Account:** Modify existing account details.
- **Delete Account:** Remove an account from the application.
- **Account Types:** Select an account type using a sliding selection interface.
- **Input Validation:** Validate account details before saving.
- **Balance Management:** Display individual account balances and total balance.
- **Local Data Storage:** Store account information using SwiftData.
- **User Interface:** Build the interface using UIKit and UIStackView.

## 🛠️ Technologies Used

- **Programming Language:** Swift
- **Framework:** UIKit
- **Database:** SwiftData
- **Architecture:** MVVM
- **UI Components:** UILabel, UIButton, UITextField, UIScrollView, UIStackView
- **Development Environment:** Xcode

## 📂 Project Structure

```text
AccountManagement/
│
├── AccountManagement/
│   │
│   ├── Models/
│   │   └── AccountType.swift
│   │
│   ├── ViewModels/
│   │   └── AccountViewModel.swift
│   │
│   ├── Views/
│   │   └── AccountOperationsView.swift
│   │
│   ├── Persistence/
│   │   └── PersistenceContoller.swift
│   │
│   ├── ViewController.swift
│   └── SceneDelegate.swift
│
└── README.md
```

## ⚙️ Application Architecture

The application follows the MVVM architecture:

1. **Model:** Defines account-related data and account types.
2. **View:** Displays account information and provides UI components for user interactions.
3. **ViewModel:** Handles account operations, validation, and business logic.
4. **Persistence:** Manages local data storage using SwiftData.
5. **ViewController:** Connects UI components with application functionality.

## 🔄 CRUD Operations

| Operation | Description |
|---|---|
| Create | Add a new bank account |
| Read | Display all available accounts |
| Update | Modify existing account details |
| Delete | Delete an existing account |

## ▶️ How to Run the Project

1. Clone the repository:

   ```bash
   git clone YOUR_GITHUB_REPOSITORY_URL
   ```

2. Open the project in Xcode.
3. Select the AccountManagement project.
4. Choose an iOS Simulator or connected iPhone.
5. Click the Run button or press `Command + R`.

## 🎯 Learning Outcomes

- Understanding Swift and UIKit fundamentals.
- Implementing CRUD operations.
- Applying MVVM architecture.
- Working with SwiftData for local persistence.
- Creating reusable UI components using UIStackView.
- Implementing input validation and error handling.
- Connecting View, ViewModel, and Model layers.

## 👨‍💻 Developer

**Vijay Kumar Reddy Putluru**

iOS Developer | Swift | UIKit | SwiftData | MVVM

---

*This project was developed as part of my iOS development learning journey to gain practical experience in Swift, UIKit, application architecture, and local data persistence.*
