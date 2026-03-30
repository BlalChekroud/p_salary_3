import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';
import 'package:p_salary_3/presentation/seance_form_screen.dart';
import 'package:p_salary_3/presentation/widgets/confirm_dialog.dart';

class SeanceListScreen extends ConsumerWidget {
  final Contrat contrat;
  const SeanceListScreen({super.key, required this.contrat});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(sProvider);
    final seancesAsync = ref.watch(seancesStreamProvider);

    return Scaffold(
      appBar: AppBar(title: Text('${s.get('seances')} (${contrat.moisAnnee})')),
      body: seancesAsync.when(
        data: (list) {
          final filteredList = list.where((s) => s.contratId == contrat.id).toList();
          if (filteredList.isEmpty) return Center(child: Text(s.get('no_data')));

          return ListView.builder(
            itemCount: filteredList.length,
            itemBuilder: (context, index) {
              final item = filteredList[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('Date: ${DateFormat('yyyy-MM-dd').format(item.date)}'),
                subtitle: Text('${s.get('nbr_heures')}: ${item.nbrHeures}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    if (await showConfirmDelete(context, ref)) {
                      ref.read(repositoryProvider).deleteSeance(item);
                    }
                  },
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SeanceFormScreen(contrat: contrat, seance: item)),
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
          MaterialPageRoute(builder: (_) => SeanceFormScreen(contrat: contrat)),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
