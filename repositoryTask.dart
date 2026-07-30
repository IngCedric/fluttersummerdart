import 'task.dart';
import 'storage.dart';

class TaskNotFoundException implements Exception {
  final int id;
  TaskNotFoundException(this.id);

  @override
  String toString() => 'Aucune tâche trouvée avec l\'id $id';
}

class Repositorytask<T extends Task> {
  List<T> items = [];
  final TaskStorage storage;

  Repositorytask({TaskStorage? storage}) : storage = storage ?? TaskStorage();

  void ajouterTache(T item) => items.add(item);

  void supprimerTache(int id) {
    items.removeWhere((item) => item.id == id);
  }

  List<T> getAll() => items;

  void marquerTerminee(int id) {
    bool trouve = false;
    for (var item in items) {
      if (item.id == id) {
        item.isOk = true;
        trouve = true;
      }
    }
    if (!trouve) {
      throw TaskNotFoundException(id);
    }
  }

  // Sauvegarder sur disque
  Future<void> sauvegarder() async {
    await storage.save(items);
  }

  // Charger depuis le disque
  Future<void> charger() async {
    final taches = await storage.load();
    items = taches.cast<T>();
  }
}
