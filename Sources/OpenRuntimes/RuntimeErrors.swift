import Foundation

public struct FileLocation: CustomStringConvertible {
    public let file: String
    public let line: Int
    public let function: String

    public init(file: String, line: Int, function: String) {
        self.file = file
        self.line = line
        self.function = function
    }

    public var description: String {
        "\(file):\(line) \(function)"
    }
}

public struct SourceLocationError: Error, CustomStringConvertible {
    public var fileLocations: [FileLocation]
    public let error: Error

    public init(fileLocations: [FileLocation], error: Error) {
        self.fileLocations = fileLocations
        self.error = error
    }

    public var description: String {
        let locs = fileLocations.dropLast(1).reversed().reduce("") { e, loc in
            e.appending("\(loc)\n")
        }
        return "\(error)\n\(locs)"
    }
}

public func annotateError<T>(_ proc: @autoclosure () throws -> T, file: String = #fileID, line: Int = #line, function: String = #function) throws -> T {
    do {
        return try proc()
    } catch {
        if let error = error as? SourceLocationError {
            var error = error
            error.fileLocations.append(FileLocation(file: file, line: line, function: function))
            throw error
        } else {
            throw annotatedError(error, file: file, line: line, function: function)
        }
    }
}

public func annotateError<T>(_ proc: @autoclosure () async throws -> T, file: String = #fileID, line: Int = #line, function: String = #function) async throws -> T {
    do {
        return try await proc()
    } catch {
        if let error = error as? SourceLocationError {
            var error = error
            error.fileLocations.append(FileLocation(file: file, line: line, function: function))
            throw error
        } else {
            throw annotatedError(error, file: file, line: line, function: function)
        }
    }
}

public func annotatedError(_ error: Error, file: String = #fileID, line: Int = #line, function: String = #function) -> Error {
    SourceLocationError(fileLocations: [FileLocation(file: file, line: line, function: function)], error: error)
}
