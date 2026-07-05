//
//  ChatAPI.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//

import Foundation

enum ChatAPI {

    static let baseURL = "http://172.20.10.4:8000"

    static func chat(
        message: String
    ) throws -> URLRequest {

        guard let url = URL(string: "\(baseURL)/chat_with_ollama") else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)

        request.httpMethod = "POST"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        let body = ChatRequest(message: message)

        request.httpBody = try JSONEncoder().encode(body)

        return request
    }
}
