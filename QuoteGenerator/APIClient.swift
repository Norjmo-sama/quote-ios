//
//  APIClient.swift
//  QuoteGenerator
//
//  Created by Molly Norman on 1/27/26.
//
import Foundation
import Observation

@Observable
class APIClient {
    static let shared = APIClient()
    var quoteGiven: Item?
    
    init() {
        Task {
            let data = await getServerData()
            await MainActor.run {
                quoteGiven = data
            }
        }
    }
    
    func getServerData() async -> Item? {
        do {
            guard let serverURL = URL(string: "http://localhost:3000/getDailyJoke") else {
                return nil
            }
            let (data, response) = try await URLSession.shared.data(from: serverURL)
            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
                print("We got a bad status code")
                return nil
            }
            
            let decoded = try JSONDecoder().decode(Item.self, from: data)
            return decoded
            
        } catch {
            print(error)
        }
        return nil
    }
}
