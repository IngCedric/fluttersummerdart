enum Priorite { low, medium, high }

abstract class Task implements Comparable<Task> {
  int id;
  String titre;
  Priorite priorite;
  DateTime? dateLimite;
  bool isOk = false;

  Task(this.id, this.titre, this.priorite, {this.dateLimite});

  void display();

  @override
  int compareTo(Task other) {
    return other.priorite.index.compareTo(priorite.index);
  }

  // Convertit l'objet en Map (pour ensuite le transformer en JSON)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'priorite':
          priorite.name, // on stocke le nom en String ("low", "medium", "high")
      'dateLimite': dateLimite
          ?.toIso8601String(), // format standard pour les dates, null si pas de date
      'isOk': isOk,
      'type': this is UrgentTask
          ? 'urgent'
          : 'simple', // pour savoir quelle classe recréer à la lecture
    };
  }

  // Recrée un objet Task (UrgentTask ou SimpleTask) à partir d'une Map JSON
  factory Task.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as int;
    final titre = json['titre'] as String;
    final priorite = Priorite.values.byName(json['priorite'] as String);
    final dateLimite = json['dateLimite'] != null
        ? DateTime.parse(json['dateLimite'] as String)
        : null;
    final isOk = json['isOk'] as bool;

    Task task;
    if (json['type'] == 'urgent') {
      task = UrgentTask(id, titre, dateLimite: dateLimite);
    } else {
      task = SimpleTask(id, titre, priorite, dateLimite: dateLimite);
    }
    task.isOk = isOk;
    return task;
  }
}

class UrgentTask extends Task {
  UrgentTask(int id, String titre, {DateTime? dateLimite})
    : super(id, titre, Priorite.high, dateLimite: dateLimite);

  @override
  void display() {
    print('la tache $titre est urgente');
  }
}

class SimpleTask extends Task {
  SimpleTask(int id, String titre, Priorite priorite, {DateTime? dateLimite})
    : super(id, titre, priorite, dateLimite: dateLimite);

  @override
  void display() {
    print('ma tache $titre du $dateLimite a pour priorite ${priorite.name}');
  }
}
