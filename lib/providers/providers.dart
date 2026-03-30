import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/repositories/app_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

final repositoryProvider = Provider<AppRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return AppRepository(db);
});

// Streams for UI
final profsStreamProvider = StreamProvider<List<Prof>>((ref) {
  return ref.watch(repositoryProvider).watchProfs();
});

final etablissementsStreamProvider = StreamProvider<List<Etablissement>>((ref) {
  return ref.watch(repositoryProvider).watchEtablissements();
});

final matieresStreamProvider = StreamProvider<List<Matiere>>((ref) {
  return ref.watch(repositoryProvider).watchMatieres();
});

final contratsStreamProvider = StreamProvider<List<Contrat>>((ref) {
  return ref.watch(repositoryProvider).watchContrats();
});

final seancesStreamProvider = StreamProvider<List<Seance>>((ref) {
  return ref.watch(repositoryProvider).watchSeances();
});
