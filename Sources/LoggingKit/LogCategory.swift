//
//  LogCategory.swift
//  LoggingKit
//
//  Created by Stanislav on 17.03.2026.
//

/// Протокол для типобезопасного определения категорий логгера.
///
/// Реализуйте его через `enum` с `String` raw value в своём модуле:
///
/// ```swift
/// enum AppCategory: String, LogCategory {
///     case network, ui, auth
/// }
///
/// let log = Log.logger(category: AppCategory.network)
/// ```
public protocol LogCategory {
    var categoryName: String { get }
}

public extension LogCategory where Self: RawRepresentable, RawValue == String {
    var categoryName: String { rawValue }
}
