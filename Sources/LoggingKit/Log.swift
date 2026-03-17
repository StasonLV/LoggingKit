//
//  Log.swift
//  LoggingKit
//
//  Created by Stanislav on 17.03.2026.
//

import OSLog

/// Фабрика логгеров. Инициализировать в struct App `subsystem`:
///
/// ```swift
/// // Один раз при старте приложения:
/// Log.configure(subsystem: "com.mycompany.myapp")
///
/// // В каждом модуле — top-level константа:
/// let log = Log.logger(category: AppCategory.network)
/// ```
public enum Log {

    private nonisolated(unsafe) static var subsystem: String = Bundle.main.bundleIdentifier ?? "unknown"

    /// Задаёт subsystem для всех логгеров, создаваемых через `Log.logger(category:)`.
    /// Вызывайте один раз при старте приложения до создания любых логгеров.
    public static func configure(subsystem: String) {
        self.subsystem = subsystem
    }

    /// Создаёт логгер с типобезопасной категорией.
    /// Размещайте результат в `Logging.swift` каждого модуля как top-level константу.
    public static func logger(category: any LogCategory) -> Logger {
        Logger(subsystem: subsystem, category: category.categoryName)
    }
}

/// Возвращает строковое представление любого типа, реализующего `CustomStringConvertible`.
/// Используется для удобной интерполяции в сообщениях `Logger`:
///
/// ```swift
/// log.debug("scene phase: \(describe(scenePhase), privacy: .public)")
/// ```
public func describe(_ value: some CustomStringConvertible) -> String {
    String(describing: value)
}
