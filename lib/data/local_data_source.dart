import 'package:flutter_application/domain/task_entity.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import '../domain/task_repository.dart';
import 'dart:async';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalDataSource implements TaskRepository {
  final FlutterSecureStorage storage;
  static const _key = "tod";

  LocalDataSource(this.storage);

  
  @override
  Future<List<void>> addTask(Todo task) async {
    final todos = await getTask();
    todos.add(task);
    await storage.write(key: _key, value: jsonEncode(todos));
    return [];
  }

  Future<List<Todo>> getTask() async {
    final String_todo = await storage.read(key: _key);
    if (String_todo != null) {
      final List<dynamic> jsonList = jsonDecode(String_todo);
      return jsonList.map((json) => Todo.fromJson(json)).toList();
    }
    return [];
  }

 
  Future<void> deleteTask(String id) async {
    final todos = await getTask();
    todos.removeWhere((task) => task.id == id);
    await storage.write(key: _key, value: jsonEncode(todos));
  }
}
