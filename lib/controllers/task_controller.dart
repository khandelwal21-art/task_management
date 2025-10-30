import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/task_model.dart';

class TaskController extends GetxController {
  final _storage = GetStorage();
  final RxList<Task> allTasks = <Task>[].obs;
  final RxList<Task> todayTasks = <Task>[].obs;
  final RxString selectedFilter = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    loadTasks();
    loadDummyData();
  }

  void loadTasks() {
    final tasksData = _storage.read('tasks');
    if (tasksData != null) {
      allTasks.value = (tasksData as List)
          .map((task) => Task.fromJson(task))
          .toList();
      todayTasks.value = allTasks.where((task) => task.isInToday).toList();
    }
  }

  void saveTasks() {
    _storage.write('tasks', allTasks.map((task) => task.toJson()).toList());
  }

  void addTask(String title, String description, TaskPriority priority) {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      priority: priority,
      createdAt: DateTime.now(),
    );
    
    allTasks.add(task);
    saveTasks();
  }

  void moveToToday(Task task) {
    final index = allTasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      allTasks[index].isInToday = true;
      todayTasks.add(allTasks[index]);
      saveTasks();
    }
  }

  void toggleTaskStatus(Task task, String? comment) {
    final index = todayTasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      todayTasks[index].status = todayTasks[index].status == TaskStatus.pending
          ? TaskStatus.completed
          : TaskStatus.pending;
      
      if (comment != null && comment.isNotEmpty) {
        todayTasks[index].comment = comment;
      }
      
      if (todayTasks[index].status == TaskStatus.completed) {
        todayTasks[index].completedAt = DateTime.now();
      } else {
        todayTasks[index].completedAt = null;
      }
      
      // Update in allTasks as well
      final allIndex = allTasks.indexWhere((t) => t.id == task.id);
      if (allIndex != -1) {
        allTasks[allIndex] = todayTasks[index];
      }
      
      saveTasks();
    }
  }

  List<Task> getFilteredTodayTasks() {
    switch (selectedFilter.value) {
      case 'Completed':
        return todayTasks.where((task) => task.status == TaskStatus.completed).toList();
      case 'Pending':
        return todayTasks.where((task) => task.status == TaskStatus.pending).toList();
      default:
        return todayTasks;
    }
  }

  void loadDummyData() {
    if (allTasks.isEmpty) {
      final dummyTasks = [
        Task(
          id: '1',
          title: 'Complete project proposal',
          description: 'Finish the quarterly project proposal document',
          priority: TaskPriority.high,
          createdAt: DateTime.now().subtract(Duration(days: 1)),
        ),
        Task(
          id: '2',
          title: 'Team meeting preparation',
          description: 'Prepare agenda and materials for team meeting',
          priority: TaskPriority.medium,
          createdAt: DateTime.now().subtract(Duration(hours: 2)),
          isInToday: true,
        ),
        Task(
          id: '3',
          title: 'Review code changes',
          description: 'Review pull requests from team members',
          priority: TaskPriority.low,
          createdAt: DateTime.now().subtract(Duration(hours: 1)),
        ),
      ];
      
      allTasks.addAll(dummyTasks);
      todayTasks.addAll(dummyTasks.where((task) => task.isInToday));
      saveTasks();
    }
  }
}
