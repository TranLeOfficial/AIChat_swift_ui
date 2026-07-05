# AIChat

## 🚀 2026-07-04

On the first day, we created the project with the necessary folders to implement **Clean Architecture** and the **MVVM** pattern in our SwiftUI chatbot project.

```
📁 Presentation
📁 Data
📁 Domain
📁 Core
📁 Resources
```

---

## 🚀 2026-07-05

### 🎯 Goals for Today

- 📌 Create the model
- 📌 Create the API endpoint
- 📌 Create the network layer
- 📌 Send the first request to the backend

### ⛳️ Project Structure

```text
AIChatApp
│
├── App
│
├── Core
│   └── Network
│       ├── APIError.swift
│       ├── NetworkService.swift
│       └── URLSessionNetworkService.swift
│
├── Domain
│   ├── Models
│   │   ├── ChatRequest.swift
│   │   └── ChatResponse.swift
│   └── Repositories
│       └── ChatRepository.swift
│
├── Data
│   ├── Remote
│   │   └── ChatAPI.swift
│   └── Repositories
│       └── ChatRepositoryImpl.swift
│
├── Presentation
│   ├── Chat
│   ├── Views
│   ├── ViewModels
│   └── Components
│
└── Resources
```

### ⛳️ Run on Device

📌 Get your Mac's IP address.

```bash
ipconfig getifaddr en0
```

Example:

```text
192.168.1.10
```

Update the `baseURL` in your project:

```swift
static let baseURL = "http://192.168.1.10:8000"
```

> 🆘 **Important:** Your Mac and iPhone must be connected to the same Wi-Fi network.
