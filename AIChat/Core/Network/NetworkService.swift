//
//  NetworkService.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//
// Abstraction
// The ViewModel will not know that URLSession exists.

import Foundation

protocol NetworkService {
    func request<T: Decodable>(
        endpoint: URLRequest
    ) async throws -> T
}
