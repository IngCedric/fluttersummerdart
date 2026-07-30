import 'dart:convert';
import 'dart:io';
import 'task.dart';

class TaskStorage {
  final String path;
  TaskStorage({this.path = 'tasks.json'});

  // Sauvegarde une liste de tâches dans le fichier JSON
  Future<void> save(List<Task> taches) async {
    final file = File(path);
    final jsonList = taches.map((t) => t.toJson()).toList(); // List<Map>
    final jsonString = jsonEncode(jsonList); // Map -> texte JSON
    await file.writeAsString(jsonString);
  }

  // Charge les tâches depuis le fichier JSON
  Future<List<Task>> load() async {
    final file = File(path);

    if (!await file.exists()) {
      return []; // pas encore de fichier => liste vide, pas une erreur
    }

    final jsonString = await file.readAsString();
    if (jsonString.trim().isEmpty) {
      return []; // fichier vide
    }

    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList
        .map((json) => Task.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
