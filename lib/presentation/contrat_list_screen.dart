import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';
import 'package:p_salary_3/presentation/contrat_form_screen.dart';
import 'package:p_salary_3/presentation/seance_list_screen.dart';
import 'package:p_salary_3/presentation/widgets/confirm_dialog.dart';

class ContratListScreen extends ConsumerWidget {
  const ContratListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(sProvider);
    final contratsAsync = ref.watch(contratsStreamProvider);
    final profsAsync = ref.watch(profsStreamProvider);
    final etablissementsAsync = ref.watch(etablissementsStreamProvider);
    final matieresAsync = ref.watch(matieresStreamProvider);

    return Scaffold(
      appBar: AppBar(title: Text(s.get('contrats'))),
      body: contratsAsync.when(
        data: (list) {
          if (list.isEmpty) return Center(child: Text(s.get('no_data')));
          
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final item = list[index];
              
              final profName = profsAsync.maybeWhen(
                data: (profs) => profs.any((p) => p.id == item.profId) 
                    ? profs.firstWhere((p) => p.id == item.profId).username 
                    : '?',
                orElse: () => '...',
              );
              final etablissementName = etablissementsAsync.maybeWhen(
                data: (ets) => ets.any((e) => e.id == item.etablissementId)
                    ? ets.firstWhere((e) => e.id == item.etablissementId).nom
                    : '?',
                orElse: () => '...',
              );
              final matiereName = matieresAsync.maybeWhen(
                data: (mats) => mats.any((m) => m.id == item.matiereId)
                    ? mats.firstWhere((m) => m.id == item.matiereId).nom
                    : '?',
                orElse: () => '...',
              );

              return ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('$profName - $etablissementName'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${s.get('matieres')}: $matiereName'),
                    Text('${s.get('month_year')}: ${item.moisAnnee}'),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.calculate, color: Colors.blue),
                      onPressed: () async {
                        final salary = await ref.read(repositoryProvider).calculateSalaryForContrat(item.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${s.get('salary')}: ${salary.toStringAsFixed(2)}')),
                          );
                        }
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        if (await showConfirmDelete(context, ref)) {
                          ref.read(repositoryProvider).deleteContrat(item);
                        }
                      },
                    ),
                  ],
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SeanceListScreen(contrat: item)),
                ),
                onLongPress: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ContratFormScreen(contrat: item)),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ContratFormScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
