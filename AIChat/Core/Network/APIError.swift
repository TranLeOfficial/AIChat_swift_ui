//
//  APIError.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//

import Foundation

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
    case serverError(String)
    case unknown
}
