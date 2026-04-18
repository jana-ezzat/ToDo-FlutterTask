import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(const TodoState(tasks: []));

  void addTask(String task) {
    if (task.trim().isEmpty) return;
    final updatedTasks = List<String>.from(state.tasks)..add(task.trim());
    emit(state.copyWith(tasks: updatedTasks, clearLastDeleted: true));
  }

  void deleteTask(int index) {
    final deletedTask = state.tasks[index];
    final updatedTasks = List<String>.from(state.tasks)..removeAt(index);
    emit(
      state.copyWith(
        tasks: updatedTasks,
        lastDeleted: deletedTask,
        lastDeletedIndex: index,
      ),
    );
  }

  void undoDelete() {
    if (state.lastDeleted == null) return;
    final updatedTasks = List<String>.from(state.tasks);
    final insertAt = (state.lastDeletedIndex! <= updatedTasks.length)
        ? state.lastDeletedIndex!
        : updatedTasks.length;
    updatedTasks.insert(insertAt, state.lastDeleted!);
    emit(state.copyWith(tasks: updatedTasks, clearLastDeleted: true));
  }
}
