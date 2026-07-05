//
//  URLSessionNetworkService.swift
//  AIChat
//
//  Created by tranthanhnhan on 5/7/26.
//
// This is implementation of protocol

import Foundation

final class URLSessionNetworkService: NetworkService {

    func request<T: Decodable>(
        endpoint: URLRequest
    ) async throws -> T {

        let (data, response) = try await URLSession.shared.data(for: endpoint)

        guard let http = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }

        guard 200...299 ~= http.statusCode else {
            throw APIError.serverError("Status \(http.statusCode)")
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw APIError.decodingError
        }
    }
}
