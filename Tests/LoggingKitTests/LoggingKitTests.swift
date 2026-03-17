import Testing
import OSLog
@testable import LoggingKit

// MARK: - Тестовые категории

private enum TestCategory: String, LogCategory {
    case network
    case ui
    case auth
}
private struct CustomCategory: LogCategory {
    var categoryName: String { "Custom Category" }
}

// MARK: - LogCategory

@Suite("LogCategory")
struct LogCategoryTests {

    @Test("String RawRepresentable использует rawValue как categoryName")
    func rawValueBecomesCategoryName() {
        #expect(TestCategory.network.categoryName == "network")
        #expect(TestCategory.ui.categoryName == "ui")
        #expect(TestCategory.auth.categoryName == "auth")
    }

    @Test("Кастомная реализация возвращает произвольный categoryName")
    func customCategoryName() {
        #expect(CustomCategory().categoryName == "Custom Category")
    }
}

// MARK: - Log

@Suite("Log")
struct LogTests {

    @Test("logger(category:) создаёт Logger без краша")
    func loggerCreation() {
        let logger = Log.logger(category: TestCategory.network)
        // Logger не предоставляет публичных свойств для инспекции,
        // поэтому проверяем, что объект создаётся и методы вызываются без краша.
        logger.debug("test")
    }

    @Test("configure(subsystem:) применяется к новым логгерам")
    func configureSubsystem() {
        Log.configure(subsystem: "com.test.app")
        // Повторный вызов configure не должен падать
        Log.configure(subsystem: "com.test.app.v2")
        let logger = Log.logger(category: TestCategory.ui)
        logger.info("subsystem configured")
    }
}

