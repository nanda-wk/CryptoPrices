//
//  Endpoint.swift
//  CryptoPrices
//
//  Created by Nanda Win Kyu on 2025-09-07.
//

import Alamofire
import Foundation

protocol Endpoint {
    var baseURL: URL { get }
    var path: String { get }
    var httpMethod: HTTPMethod { get }
    var httpHeaders: HTTPHeaders { get }
    var parameters: Parameters? { get }
    var parameterEncoding: ParameterEncoding? { get }
}

extension Endpoint {
    var url: URL {
        guard !path.isEmpty else {
            return baseURL
        }
        return baseURL.appending(path: path)
    }
}
