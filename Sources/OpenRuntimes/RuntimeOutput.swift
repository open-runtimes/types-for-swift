import Foundation

public struct RuntimeOutput {
    public let body: Data
    public let statusCode: Int
    public let headers: [String: String]
    public var stream: (@Sendable () async throws -> Data?)?

    public init(
        body: Data,
        statusCode: Int,
        headers: [String: String],
        stream: (@Sendable () async throws -> Data?)? = nil
    ) {
        self.body = body
        self.statusCode = statusCode
        self.headers = headers
        self.stream = stream
    }
}
