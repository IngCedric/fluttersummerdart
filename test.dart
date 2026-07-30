import 'dart:math';

import 'package:test/test.dart';
import 'task.dart';
import 'repositoryTask.dart';

void main() {
  group('Repositorytask', () {
    test('ajouter une tâche fonctionne', () {
      var repo = Repositorytask<Task>();
      var tache = SimpleTask(1, 'Faire les courses', Priorite.low);

      repo.ajouterTache(tache);

      expect(repo.getAll().length, 1);
      expect(repo.getAll().first.titre, 'Faire les courses');
    });

    // test 2 - marquer une tache terminée

    test('marquer une tache comme terminee', () {
      var repo2 = Repositorytask<Task>();
      var tache2 = UrgentTask(2, 'Marche urgente');

      repo2.ajouterTache(tache2);

      repo2.marquerTerminee(2);

      expect(tache2.isOk, true);
    });

    // test 3 - marquer terminee une tache inexistante

    test('marquer terminee une tache inexistante', () {
      var repo3 = Repositorytask<Task>();
      expect(
        () => repo3.marquerTerminee(10),
        throwsA(isA<TaskNotFoundException>()),
      );
    });

    // test 4 - test de la suppression d'une tache

    test('suppression d\'une tache', () {
      var repo4 = Repositorytask<Task>();
      var tache4 = UrgentTask(4, 'ma tache a supprimer');

      repo4.ajouterTache(tache4);

      repo4.supprimerTache(4);

      expect(repo4.getAll().length, 0);
    });

    // test 5
    test('tri des taches par priorite', () {
      // Arrange
      var t1 = SimpleTask(1, 'Tâche basse', Priorite.low);
      var t2 = UrgentTask(2, 'Tâche haute');
      var t3 = SimpleTask(3, 'Tâche moyenne', Priorite.medium);

      var taches = <Task>[t1, t2, t3]; // volontairement dans le désordre

      // Act
      taches.sort();

      // Assert : d'après ton compareTo(), les priorités hautes viennent en premier
      expect(taches[0].priorite, Priorite.high);
      expect(taches[1].priorite, Priorite.medium);
      expect(taches[2].priorite, Priorite.low);
    });
  });
}
