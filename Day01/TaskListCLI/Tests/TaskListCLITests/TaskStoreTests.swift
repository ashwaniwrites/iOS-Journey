import XCTest
@testable import TaskListCLI

final class TaskStoreTests: XCTestCase {
    func testAddToggleRemove() {
        let store = TaskStore()
        let task = store.add("Learn Swift")

        XCTAssertEqual(store.all().count, 1)
        XCTAssertFalse(store.all()[0].isDone)

        XCTAssertTrue(store.toggleDone(id: task.id))
        XCTAssertTrue(store.all()[0].isDone)

        XCTAssertTrue(store.remove(id: task.id))
        XCTAssertEqual(store.all().count, 0)
    }
}
