//
//  APIService.swift
//  KPMG
//
//  Created by sunil biloniya on 31/12/26.
//

import Foundation

import Foundation
enum APIError: LocalizedError {
    case invalidUrl
    case invalidResponse
    case decodeError
    case pageNotFound
    case serverError
    case httpError(Int)
    
    var msg: String?{
        switch self {
        case .invalidUrl: return "Please enter valid url"
        case .invalidResponse: return "Invalid response"
        case .decodeError: return "Decodeing error"
        case .pageNotFound: return "Page not found"
        case .serverError: return "Somethig went wrong"
        case .httpError(let code): return "Server Error: status code \(code)"
            
        }
    }
}
protocol APIServiceProtocol {
    func request<T: Decodable>(url: String) async throws -> T
}

class APIService : APIServiceProtocol {
    func request<T: Decodable>(url: String) async throws -> T {
        guard let urls = URL(string: url) else { throw APIError.invalidUrl }
        
        let (data, response) = try await URLSession.shared.data(from: urls)
        
        guard let http = response as? HTTPURLResponse else { throw APIError.invalidResponse }
        
        guard http.statusCode >= 200 && http.statusCode <= 299 else {
            switch http.statusCode {
            case 404: throw APIError.pageNotFound
            case 500...599: throw APIError.serverError
            default:
                throw APIError.httpError(http.statusCode)
            }
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch  {
            throw APIError.decodeError
        }
    }
}


