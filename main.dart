import 'dart:io';
import 'repositoryTask.dart';
import 'task.dart';

Future<void> main() async {
  var repo = Repositorytask<Task>();
  await repo.charger();

  bool continuer = true;

  while (continuer) {
    afficherMenu();
    String? choix = stdin.readLineSync();

    try {
      switch (choix) {
        case '1':
          ajouterTacheCLI(repo);
          break;
        case '2':
          listerTachesCLI(repo);
          break;
        case '3':
          marquerTermineeCLI(repo);
          break;
        case '4':
          supprimerTacheCLI(repo);
          break;
        case '5':
          await repo.sauvegarder();
          print('Données sauvegardées. À bientôt !');
          continuer = false;
          break;
        default:
          print('Choix invalide, réessayez.');
      }
    } on TaskNotFoundException catch (e) {
      print('Erreur : $e');
    } catch (e) {
      print('Une erreur inattendue est survenue : $e');
    }

    // Sauvegarde automatique après chaque action (sauf quitter, déjà fait)
    if (continuer) {
      await repo.sauvegarder();
    }
  }
}

void afficherMenu() {
  print('\n=== Gestionnaire de tâches ===');
  print('1. Ajouter une tâche');
  print('2. Lister les tâches');
  print('3. Marquer une tâche comme terminée');
  print('4. Supprimer une tâche');
  print('5. Quitter');
  print('Votre choix : ');
}

void ajouterTacheCLI(Repositorytask<Task> repo) {
  print('Titre de la tâche : ');
  String titre = stdin.readLineSync() ?? '';

  print('Priorité (low / medium / high) : ');
  String prioriteInput = stdin.readLineSync() ?? 'low';
  Priorite priorite = Priorite.values.byName(prioriteInput);

  print('Date limite (AAAA-MM-JJ), ou laissez vide : ');
  String? dateInput = stdin.readLineSync();
  DateTime? dateLimite = (dateInput != null && dateInput.isNotEmpty)
      ? DateTime.parse(dateInput)
      : null;

  int nouvelId = repo.getAll().isEmpty
      ? 1
      : repo.getAll().map((t) => t.id).reduce((a, b) => a > b ? a : b) + 1;

  Task tache;
  if (priorite == Priorite.high) {
    tache = UrgentTask(nouvelId, titre, dateLimite: dateLimite);
  } else {
    tache = SimpleTask(nouvelId, titre, priorite, dateLimite: dateLimite);
  }

  repo.ajouterTache(tache);
  print('Tâche ajoutée avec l\'id $nouvelId !');
}

void listerTachesCLI(Repositorytask<Task> repo) {
  var taches = repo.getAll();
  if (taches.isEmpty) {
    print('Aucune tâche pour le moment.');
    return;
  }

  taches.sort();
  print('\n--- Liste des tâches (triée par priorité) ---');
  for (var t in taches) {
    String statut = t.isOk ? '[X]' : '[ ]';
    print('$statut (id: ${t.id}) ');
    t.display();
  }
}

void marquerTermineeCLI(Repositorytask<Task> repo) {
  print('ID de la tâche à marquer comme terminée : ');
  int id = int.parse(stdin.readLineSync() ?? '0');
  repo.marquerTerminee(id);
  print('Tâche $id marquée comme terminée !');
}

void supprimerTacheCLI(Repositorytask<Task> repo) {
  print('ID de la tâche à supprimer : ');
  int id = int.parse(stdin.readLineSync() ?? '0');
  repo.supprimerTache(id);
  print('Tâche $id supprimée !');
}
