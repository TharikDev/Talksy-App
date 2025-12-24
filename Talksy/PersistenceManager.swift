//
//  PersistenceManager.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import Foundation

final class PersistenceManager {
    static let shared = PersistenceManager()
    private init() {}
    
     func docsURL() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    func save<T: Codable>(_ object: T, to filename: String) {
        let url = docsURL().appendingPathComponent(filename)
        do {
            let data = try JSONEncoder().encode(object)
            try data.write(to: url, options: .atomic)
        } catch {
            print("Persistence save error: \(error)")
        }
    }
    
    func load<T: Codable>(_ filename: String, as type: T.Type) -> T? {
        let url = docsURL().appendingPathComponent(filename)
        guard FileManager.default.fileExists(atPath: url.path) else { return nil }
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            print("Persistence load error: \(error)")
            return nil
        }
    }
}
