import Foundation

struct Endpoint<T: Decodable>: Decodable {
    let resultCount: Int
    let results: [T]
}
