import 'task_entity.dart';
import '../data/local_data_source.dart';
import 'task_repository.dart';

class Add {
  final TaskRepository taskRepository;

  Add(this.taskRepository);

  Future<void> addTask(Todo task) async {
    await taskRepository.addTask(task);
  }
  Future<void> get(Todo task) async {
    await taskRepository.getTask();
  }
  Future<void> delete(Todo task) async {
    await taskRepository.deleteTask(task.id);
  }
}

