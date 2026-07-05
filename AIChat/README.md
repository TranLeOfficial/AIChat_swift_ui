====== Đây là FILE README.md ======== This is my readme.md file ================

🚀 (2026-07-04)
    On the first day, we created the project with the necessary folders to implement Clean Architecture and the MVVM pattern in our SwiftUI chatbot project.
       📁 Presentation
       📁 Data
       📁 Domain
       📁 Core
       📁 Resources

🚀 (2026-07-05)
   Goals for Today
       📌 Create the model
       📌 Create the API endpoint
       📌 Create the network layer
       📌 Send the first request to the backend
   ⛳️ Struct of the project for today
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
   |
   └── Resources
   
   ⛳️ RUN ON DEVICE
   📌 You run command to get IP of MAC
   🆘 The Mac and iPhone must be connected to the same network
   ```bash
   ipconfig getifaddr en0
   ```
   For example IP: 192.168.1.10
   You'll change BaseURL = "http://192.168.1.10:8000" 
