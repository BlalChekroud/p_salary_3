import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';
import 'package:p_salary_3/presentation/matiere_form_screen.dart';
import 'package:p_salary_3/presentation/widgets/confirm_dialog.dart';

class MatiereListScreen extends ConsumerStatefulWidget {
  const MatiereListScreen({super.key});

  @override
  ConsumerState<MatiereListScreen> createState() => _MatiereListScreenState();
}

class _MatiereListScreenState extends ConsumerState<MatiereListScreen> {
  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(sProvider);
    final matieresAsync = ref.watch(matieresStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.get('matieres')),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: s.get('name'),
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = "");
                        },
                      )
                    : null,
              ),
              onChanged: (v) => setState(() => _searchQuery = v),
            ),
          ),
        ),
      ),
      body: matieresAsync.when(
        data: (list) {
          final filtered = list.where((m) => m.nom.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
          return ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final item = filtered[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${item.id}')),
                title: Text(item.nom),
                subtitle: Text('${s.get('tarif')}: ${item.tarif}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    if (await showConfirmDelete(context, ref)) {
                      ref.read(repositoryProvider).deleteMatiere(item);
                    }
                  },
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MatiereFormScreen(matiere: item)),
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
          MaterialPageRoute(builder: (_) => const MatiereFormScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
