## Application de gestion des taches pour la validation de mon niveau 1 dart

## Fonctionnalités
Ajouter une tâche (titre, priorité low/medium/high, date limite optionnelle)
Lister toutes les tâches (triées par priorité)
Marquer une tâche comme terminée
Supprimer une tâche
Sauvegarde automatique des données dans un fichier tasks.json

## Exigences techniques respectée

- Utiliser les classes abstraites et l'héritage (ex: Task → UrgentTask)
- Implémenter au moins une interface
- Utiliser les génériques (ex: Repository<T>)
- Gérer les erreurs avec des exceptions personnalisées
- Écrire au moins 5 tests unitaires avec le package `test`

## Installation

1. Cloner le dépôt :
```bash
git clone https://github.com/IngCedric/fluttersummerdart
cd module1dart
```

2. Installer les dépendances :
```bash
dart pub get
```

## Lancer l'application

```bash
dart run bin/main.dart
```

Un menu interactif s'affiche dans le terminal :
```
=== Gestionnaire de tâches ===
1. Ajouter une tâche
2. Lister les tâches
3. Marquer une tâche comme terminée
4. Supprimer une tâche
5. Quitter
```

Suivre les instructions à l'écran pour chaque action. Les données sont automatiquement sauvegardées dans `tasks.json` à la racine du projet après chaque modification.


## Lancer les tests

```bash
dart test
```

5 tests unitaires couvrent :
- L'ajout d'une tâche
- Le marquage d'une tâche comme terminée
- La levée d'une exception pour une tâche inexistante
- La suppression d'une tâche
- Le tri des tâches par priorité

```