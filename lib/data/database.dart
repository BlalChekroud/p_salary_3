import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'database.g.dart';

class Profs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get username => text()();
  TextColumn get role => text()();
  TextColumn get email => text().unique()();
  TextColumn get password => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class Etablissements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class Matieres extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text()();
  RealColumn get tarif => real()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class Contrats extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get moisAnnee => text()();
  IntColumn get profId => integer().references(Profs, #id)();
  IntColumn get etablissementId => integer().references(Etablissements, #id)();
  IntColumn get matiereId => integer().references(Matieres, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class Seances extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get contratId => integer().references(Contrats, #id)();
  DateTimeColumn get date => dateTime()();
  RealColumn get nbrHeures => real()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class Students extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get points => integer().withDefault(const Constant(0))();
  IntColumn get profId => integer().references(Profs, #id)();
  IntColumn get etablissementId => integer().references(Etablissements, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [Profs, Etablissements, Matieres, Contrats, Seances, Students])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 4; 

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          if (from < 2) await m.createTable(students);
          if (from < 3) await m.addColumn(students, students.etablissementId);
          if (from < 4) await m.addColumn(students, students.createdAt);
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  // Prof CRUD (Sorted by ID Desc)
  Future<List<Prof>> getAllProfs() => (select(profs)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).get();
  Stream<List<Prof>> watchAllProfs() => (select(profs)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).watch();
  Future<int> insertProf(ProfsCompanion prof) => into(profs).insert(prof);
  Future<bool> updateProf(Prof prof) => update(profs).replace(prof);
  Future<int> deleteProf(Prof prof) => delete(profs).delete(prof);
  Future<Prof?> getProfByEmail(String email) => (select(profs)..where((t) => t.email.equals(email))).getSingleOrNull();
  Future<Prof?> getProfById(int id) => (select(profs)..where((t) => t.id.equals(id))).getSingleOrNull();

  // Etablissement CRUD (Sorted by ID Desc)
  Future<List<Etablissement>> getAllEtablissements() => (select(etablissements)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).get();
  Stream<List<Etablissement>> watchAllEtablissements() => (select(etablissements)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).watch();
  Future<int> insertEtablissement(EtablissementsCompanion etablissement) => into(etablissements).insert(etablissement);
  Future<bool> updateEtablissement(Etablissement etablissement) => update(etablissements).replace(etablissement);
  Future<int> deleteEtablissement(Etablissement etablissement) => delete(etablissements).delete(etablissement);

  // Matiere CRUD (Sorted by ID Desc)
  Future<List<Matiere>> getAllMatieres() => (select(matieres)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).get();
  Stream<List<Matiere>> watchAllMatieres() => (select(matieres)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).watch();
  Future<int> insertMatiere(MatieresCompanion matiere) => into(matieres).insert(matiere);
  Future<bool> updateMatiere(Matiere matiere) => update(matieres).replace(matiere);
  Future<int> deleteMatiere(Matiere matiere) => delete(matieres).delete(matiere);

  // Contrat CRUD (Sorted by ID Desc)
  Future<List<Contrat>> getAllContrats() => (select(contrats)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).get();
  Stream<List<Contrat>> watchAllContrats() => (select(contrats)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).watch();
  Future<int> insertContrat(ContratsCompanion contrat) => into(contrats).insert(contrat);
  Future<bool> updateContrat(Contrat contrat) => update(contrats).replace(contrat);
  Future<int> deleteContrat(Contrat contrat) => delete(contrats).delete(contrat);

  // Seance CRUD (Sorted by ID Desc)
  Future<List<Seance>> getAllSeances() => (select(seances)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).get();
  Stream<List<Seance>> watchAllSeances() => (select(seances)..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).watch();
  Future<int> insertSeance(SeancesCompanion seance) => into(seances).insert(seance);
  Future<bool> updateSeance(Seance seance) => update(seances).replace(seance);
  Future<int> deleteSeance(Seance seance) => delete(seances).delete(seance);

  // Student CRUD (Sorted by ID Asc - Oldest to Newest)
  Stream<List<Student>> watchStudentsByProf(int profId) => (select(students)..where((t) => t.profId.equals(profId))..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.asc)])).watch();
  Stream<List<Student>> watchStudentsByEtab(int etabId) => (select(students)..where((t) => t.etablissementId.equals(etabId))..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.asc)])).watch();
  Future<int> insertStudent(StudentsCompanion student) => into(students).insert(student);
  Future<bool> updateStudent(Student student) => update(students).replace(student);
  Future<int> deleteStudent(Student student) => delete(students).delete(student);

  // Custom Queries
  Stream<List<Seance>> watchSeancesByContrat(int contratId) {
    return (select(seances)..where((t) => t.contratId.equals(contratId))..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])).watch();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}
