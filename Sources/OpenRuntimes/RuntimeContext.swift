import Foundation

public protocol CollectionType {}
extension Array: CollectionType {}
extension Set: CollectionType {}
extension Dictionary: CollectionType {}
extension NSArray: CollectionType {}
extension NSSet: CollectionType {}
extension NSDictionary: CollectionType {}

public class RuntimeContext: @unchecked Sendable {
    public let req: RuntimeRequest
    public let res: RuntimeResponse
    public let logger: RuntimeLogger

    public init(request: RuntimeRequest, response: RuntimeResponse, logger: RuntimeLogger) {
        req = request
        res = response
        self.logger = logger
    }

    public func log(_ message: Any) {
        logger.write(message: message, type: RuntimeLogger.TYPE_LOG)
    }

    public func error(_ message: Any) {
        logger.write(message: message, type: RuntimeLogger.TYPE_ERROR)
    }
}
