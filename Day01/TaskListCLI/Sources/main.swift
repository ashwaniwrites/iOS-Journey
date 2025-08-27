import Foundation

enum Command: String {
    case list, add, done, delete, help
}

func printHelp() {
    print("""
    TaskListCLI
      list
      add "title"
      done <uuid>
      delete <uuid>
      help
    """)
}

let args = Array(CommandLine.arguments.dropFirst())
let store = TaskStore()

guard let first = args.first else {
    printHelp()
    exit(0)
}

guard let cmd = Command(rawValue: first) else {
    print("Unknown command: " + first)
    printHelp()
    exit(1)
}

switch cmd {
case .list:
    let tasks = store.all()
    if tasks.isEmpty {
        print("No tasks.")
    } else {
        for t in tasks {
            let status = t.isDone ? "✅" : "⬜️"
            print(t.id.uuidString + " | " + status + " " + t.title)
        }
    }

case .add:
    guard args.count >= 2 else {
        print("Usage: add \"title\"")
        exit(1)
    }
    let title = args.dropFirst().joined(separator: " ")
    let task = store.add(title)
    print("Added: " + task.id.uuidString + " " + task.title)

case .done:
    guard args.count == 2, let id = UUID(uuidString: args[1]) else {
        print("Usage: done <uuid>")
        exit(1)
    }
    if store.toggleDone(id: id) {
        print("Marked done.")
    } else {
        print("Task not found.")
    }

case .delete:
    guard args.count == 2, let id = UUID(uuidString: args[1]) else {
        print("Usage: delete <uuid>")
        exit(1)
    }
    if store.remove(id: id) {
        print("Deleted.")
    } else {
        print("Task not found.")
    }

case .help:
    printHelp()
}
