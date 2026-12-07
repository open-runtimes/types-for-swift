import Foundation
import Vapor

public class RuntimeRequest {
    /// The underlying Vapor Request, see context.req.raw
    public let raw: Request
    public let bodyBinary: Data
    public let headers: [String: String]
    public let method: String
    public let url: String
    public let scheme: String?
    public let host: String
    public let port: Int?
    public let path: String
    public let queryString: String?
    public let query: [String: String]?

    public init(
        bodyBinary: Data,
        headers: [String: String],
        method: String,
        url: String,
        scheme: String?,
        host: String,
        port: Int?,
        path: String,
        queryString: String?,
        query: [String: String]?,
        raw: Request
    ) {
        self.raw = raw
        self.bodyBinary = bodyBinary
        self.headers = headers
        self.method = method
        self.url = url
        self.scheme = scheme
        self.host = host
        self.port = port
        self.path = path
        self.queryString = queryString
        self.query = query
    }

    public var bodyText: String {
        if let text = String(data: bodyBinary, encoding: .utf8) {
            return text
        } else {
            return ""
        }
    }

    public var bodyJson: [String: Any?] {
        if !bodyText.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines).isEmpty,
           bodyText != "\"\""
        {
            do {
                return try JSONSerialization.jsonObject(
                    with: bodyText.data(using: .utf8)!,
                    options: .allowFragments
                ) as! [String: Any?]
            } catch {
                return [String: Any?]()
            }
        } else {
            return [String: Any?]()
        }
    }

    public var bodyRaw: String {
        bodyText
    }

    public var body: Any {
        let contentType = (headers["content-type"] ?? "text/plain").lowercased()

        if contentType.hasPrefix("application/json") {
            return bodyJson
        }

        return bodyText
    }
}
