import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';
import 'package:p_salary_3/presentation/prof_form_screen.dart';
import 'package:p_salary_3/presentation/widgets/confirm_dialog.dart';

class ProfListScreen extends ConsumerStatefulWidget {
  const ProfListScreen({super.key});

  @override
  ConsumerState<ProfListScreen> createState() => _ProfListScreenState();
}

class _ProfListScreenState extends ConsumerState<ProfListScreen> {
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
    final profsAsync = ref.watch(profsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.get('professors')),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: s.get('username'),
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
      body: profsAsync.when(
        data: (profs) {
          final filtered = profs
              .where((p) => p.username.toLowerCase().contains(_searchQuery.toLowerCase()) || 
                            p.email.toLowerCase().contains(_searchQuery.toLowerCase()))
              .toList();

          return ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final prof = filtered[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${prof.id}')),
                title: Text(prof.username),
                subtitle: Text(prof.email),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    if (await showConfirmDelete(context, ref)) {
                      ref.read(repositoryProvider).deleteProf(prof);
                    }
                  },
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProfFormScreen(prof: prof)),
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
          MaterialPageRoute(builder: (_) => const ProfFormScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
