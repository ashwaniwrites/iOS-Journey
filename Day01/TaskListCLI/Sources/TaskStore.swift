import Foundation

struct Task: Codable, Equatable, Identifiable {
    let id: UUID
    var title: String
    var isDone: Bool

    init(id: UUID = UUID(), title: String, isDone: Bool = false) {
        self.id = id
        self.title = title
        self.isDone = isDone
    }
}

final class TaskStore {
    private(set) var tasks: [Task] = []

    @discardableResult
    func add(_ title: String) -> Task {
        let t = Task(title: title)
        tasks.append(t)
        return t
    }

    @discardableResult
    func toggleDone(id: UUID) -> Bool {
        guard let idx = tasks.firstIndex(where: { $0.id == id }) else { return false }
        tasks[idx].isDone.toggle()
        return true
    }

    @discardableResult
    func remove(id: UUID) -> Bool {
        guard let idx = tasks.firstIndex(where: { $0.id == id }) else { return false }
        tasks.remove(at: idx)
        return true
    }

    func all() -> [Task] { tasks }
}
