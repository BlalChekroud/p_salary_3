import 'package:p_salary_3/data/database.dart';
import 'package:drift/drift.dart';

class AppRepository {
  final AppDatabase db;

  AppRepository(this.db);

  // Profs
  Stream<List<Prof>> watchProfs() => db.watchAllProfs();
  Future<int> addProf(ProfsCompanion prof) => db.insertProf(prof);
  Future<bool> updateProf(Prof prof) => db.updateProf(prof);
  Future<int> deleteProf(Prof prof) => db.deleteProf(prof);

  // Etablissements
  Stream<List<Etablissement>> watchEtablissements() => db.watchAllEtablissements();
  Future<int> addEtablissement(EtablissementsCompanion etablissement) => db.insertEtablissement(etablissement);
  Future<bool> updateEtablissement(Etablissement etablissement) => db.updateEtablissement(etablissement);
  Future<int> deleteEtablissement(Etablissement etablissement) => db.deleteEtablissement(etablissement);

  // Matieres
  Stream<List<Matiere>> watchMatieres() => db.watchAllMatieres();
  Future<int> addMatiere(MatieresCompanion matiere) => db.insertMatiere(matiere);
  Future<bool> updateMatiere(Matiere matiere) => db.updateMatiere(matiere);
  Future<int> deleteMatiere(Matiere matiere) => db.deleteMatiere(matiere);

  // Contrats
  Stream<List<Contrat>> watchContrats() => db.watchAllContrats();
  Future<int> addContrat(ContratsCompanion contrat) => db.insertContrat(contrat);
  Future<bool> updateContrat(Contrat contrat) => db.updateContrat(contrat);
  Future<int> deleteContrat(Contrat contrat) => db.deleteContrat(contrat);

  // Seances
  Stream<List<Seance>> watchSeances() => db.watchAllSeances();
  Stream<List<Seance>> watchSeancesByContrat(int contratId) => db.watchSeancesByContrat(contratId);
  Future<int> addSeance(SeancesCompanion seance) => db.insertSeance(seance);
  Future<bool> updateSeance(Seance seance) => db.updateSeance(seance);
  Future<int> deleteSeance(Seance seance) => db.deleteSeance(seance);

  // Business Logic: Salary Calculation
  Future<double> calculateSalaryForContrat(int contratId) async {
    final contrat = await (db.select(db.contrats)..where((t) => t.id.equals(contratId))).getSingle();
    final matiere = await (db.select(db.matieres)..where((t) => t.id.equals(contrat.matiereId))).getSingle();
    final seancesList = await (db.select(db.seances)..where((t) => t.contratId.equals(contratId))).get();
    
    double totalHours = 0;
    for (var seance in seancesList) {
      totalHours += seance.nbrHeures;
    }
    return totalHours * matiere.tarif;
  }

  // Monthly Report Logic
  Stream<List<MonthlySalaryReport>> watchMonthlySalaries() {
    return db.select(db.contrats).watch().asyncMap((contrats) async {
      final List<MonthlySalaryReport> reports = [];
      Map<String, Map<int, double>> map = {}; // Month -> {EtabId -> Amount}

      for (var contrat in contrats) {
        final salary = await calculateSalaryForContrat(contrat.id);
        map.putIfAbsent(contrat.moisAnnee, () => {});
        map[contrat.moisAnnee]![contrat.etablissementId] = (map[contrat.moisAnnee]![contrat.etablissementId] ?? 0) + salary;
      }

      final etabs = await db.getAllEtablissements();

      map.forEach((month, etabMap) {
        double totalMonth = 0;
        List<EtabSalary> etabSalaries = [];
        
        etabMap.forEach((etabId, amount) {
          final etab = etabs.firstWhere((e) => e.id == etabId);
          etabSalaries.add(EtabSalary(etabName: etab.nom, amount: amount));
          totalMonth += amount;
        });

        reports.add(MonthlySalaryReport(
          month: month,
          etabSalaries: etabSalaries,
          totalAmount: totalMonth,
        ));
      });

      return reports;
    });
  }
}

class MonthlySalaryReport {
  final String month;
  final List<EtabSalary> etabSalaries;
  final double totalAmount;

  MonthlySalaryReport({required this.month, required this.etabSalaries, required this.totalAmount});
}

class EtabSalary {
  final String etabName;
  final double amount;

  EtabSalary({required this.etabName, required this.amount});
}
