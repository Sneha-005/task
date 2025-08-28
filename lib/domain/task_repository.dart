import '../data/local_data_source.dart';
import 'task_entity.dart';

abstract class TaskRepository {
  Future<List<void>> addTask(Todo task);
  Future<List<Todo?>> getTask();
  Future<void> deleteTask(String id);
}
