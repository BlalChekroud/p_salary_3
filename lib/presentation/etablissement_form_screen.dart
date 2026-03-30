import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';

class EtablissementFormScreen extends ConsumerStatefulWidget {
  final Etablissement? etablissement;
  const EtablissementFormScreen({super.key, this.etablissement});

  @override
  ConsumerState<EtablissementFormScreen> createState() => _EtablissementFormScreenState();
}

class _EtablissementFormScreenState extends ConsumerState<EtablissementFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomController;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.etablissement?.nom ?? '');
  }

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      final repository = ref.read(repositoryProvider);
      if (widget.etablissement == null) {
        await repository.addEtablissement(EtablissementsCompanion(
          nom: drift.Value(_nomController.text),
        ));
      } else {
        await repository.updateEtablissement(widget.etablissement!.copyWith(
          nom: _nomController.text,
          updatedAt: DateTime.now(),
        ));
      }
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(sProvider);
    return Scaffold(
      appBar: AppBar(title: Text(widget.etablissement == null ? '${s.get('add')} ${s.get('etablissements')}' : '${s.get('edit')} ${s.get('etablissements')}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomController,
                decoration: InputDecoration(labelText: s.get('name')),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: Text(s.get('save')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
