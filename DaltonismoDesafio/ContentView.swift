import SwiftUI

// MARK: - Models
struct Task: Identifiable {
    let id = UUID()
    let title: String
    let priority: Priority
    let status: TaskStatus
    let dueDate: Date
}

enum Priority {
    case low, medium, high, urgent
    
    var color: Color {
        switch self {
        case .low: return .green
        case .medium: return .yellow
        case .high: return .orange
        case .urgent: return .red
        }
    }
    
    var name: String {
        switch self {
        case .low: return "Low"
        case .medium: return "Medium"
        case .high: return "High"
        case .urgent: return "Urgent"
        }
    }
}

enum TaskStatus {
    case pending, inProgress, completed
    
    var color: Color {
        switch self {
        case .pending: return .red
        case .inProgress: return .orange
        case .completed: return .green
        }
    }
}

// MARK: - Main View
struct TaskManagerView: View {
    @State private var selectedTab = 0
    @State private var tasks = SampleTasks.tasks
    
    var body: some View {
        TabView(selection: $selectedTab) {
            TaskListView(tasks: $tasks)
                .tabItem {
                    Label("Tasks", systemImage: "list.bullet")
                }
                .tag(0)
            
            PriorityView(tasks: tasks)
                .tabItem {
                    Label("Priority", systemImage: "exclamationmark.triangle")
                }
                .tag(1)
            
            StatsView(tasks: tasks)
                .tabItem {
                    Label("Stats", systemImage: "chart.bar")
                }
                .tag(2)
        }
    }
}

// MARK: - Task List View
struct TaskListView: View {
    @Binding var tasks: [Task]
    
    var body: some View {
        NavigationView {
            List {
                ForEach(tasks) { task in
                    TaskRow(task: task)
                }
            }
            .navigationTitle("My Tasks")
        }
    }
}

// MARK: - Task Row
struct TaskRow: View {
    let task: Task
    
    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(task.status.color)
                .frame(width: 10, height: 10)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.headline)
                
                HStack {
                    Text(task.dueDate, style: .date)
                        .font(.caption)
                        .foregroundStyle(.gray.opacity(0.6))
                    
                    Circle()
                        .fill(task.priority.color)
                        .frame(width: 8, height: 8)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Priority View
struct PriorityView: View {
    let tasks: [Task]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    PriorityCard(priority: .urgent, count: tasks.filter { $0.priority == .urgent }.count)
                    PriorityCard(priority: .high, count: tasks.filter { $0.priority == .high }.count)
                    PriorityCard(priority: .medium, count: tasks.filter { $0.priority == .medium }.count)
                    PriorityCard(priority: .low, count: tasks.filter { $0.priority == .low }.count)
                }
                .padding()
            }
            .navigationTitle("Priority Levels")
        }
    }
}

// MARK: - Priority Card
struct PriorityCard: View {
    let priority: Priority
    let count: Int
    
    var body: some View {
        HStack {
            Circle()
                .fill(priority.color)
                .frame(width: 20, height: 20)
            
            Text(priority.name)
                .font(.headline)
            
            Spacer()
            
            Text("\(count)")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(priority.color)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(priority.color.opacity(0.1))
        )
    }
}

// MARK: - Stats View
struct StatsView: View {
    let tasks: [Task]
    
    var pendingCount: Int {
        tasks.filter { $0.status == .pending }.count
    }
    
    var inProgressCount: Int {
        tasks.filter { $0.status == .inProgress }.count
    }
    
    var completedCount: Int {
        tasks.filter { $0.status == .completed }.count
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Spacer()
                
                StatCard(title: "Pending", count: pendingCount, color: .red)
                StatCard(title: "In Progress", count: inProgressCount, color: .orange)
                StatCard(title: "Completed", count: completedCount, color: .green)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Statistics")
        }
    }
}

// MARK: - Stat Card
struct StatCard: View {
    let title: String
    let count: Int
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Text("\(count)")
                .font(.system(size: 48))
                .fontWeight(.bold)
                .foregroundStyle(color)
            
            Text(title)
                .font(.headline)
                .foregroundStyle(.gray.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 30)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(color.opacity(0.15))
        )
    }
}

// MARK: - Sample Data
struct SampleTasks {
    static let tasks: [Task] = [
        Task(title: "Complete project proposal", priority: .urgent, status: .pending, dueDate: Date()),
        Task(title: "Review code changes", priority: .high, status: .inProgress, dueDate: Date().addingTimeInterval(86400)),
        Task(title: "Update documentation", priority: .medium, status: .pending, dueDate: Date().addingTimeInterval(172800)),
        Task(title: "Team meeting preparation", priority: .high, status: .inProgress, dueDate: Date().addingTimeInterval(259200)),
        Task(title: "Fix bug in login flow", priority: .urgent, status: .completed, dueDate: Date().addingTimeInterval(-86400)),
        Task(title: "Design new feature mockups", priority: .medium, status: .pending, dueDate: Date().addingTimeInterval(345600)),
        Task(title: "Write unit tests", priority: .low, status: .completed, dueDate: Date().addingTimeInterval(-172800)),
        Task(title: "Update dependencies", priority: .low, status: .pending, dueDate: Date().addingTimeInterval(432000))
    ]
}
