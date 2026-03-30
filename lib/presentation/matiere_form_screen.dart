import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';

class MatiereFormScreen extends ConsumerStatefulWidget {
  final Matiere? matiere;
  const MatiereFormScreen({super.key, this.matiere});

  @override
  ConsumerState<MatiereFormScreen> createState() => _MatiereFormScreenState();
}

class _MatiereFormScreenState extends ConsumerState<MatiereFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomController;
  late TextEditingController _tarifController;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.matiere?.nom ?? '');
    _tarifController = TextEditingController(text: widget.matiere?.tarif.toString() ?? '');
  }

  @override
  void dispose() {
    _nomController.dispose();
    _tarifController.dispose();
    super.dispose();
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      final repository = ref.read(repositoryProvider);
      final tarif = double.tryParse(_tarifController.text) ?? 0.0;
      
      if (widget.matiere == null) {
        await repository.addMatiere(MatieresCompanion(
          nom: drift.Value(_nomController.text),
          tarif: drift.Value(tarif),
        ));
      } else {
        await repository.updateMatiere(widget.matiere!.copyWith(
          nom: _nomController.text,
          tarif: tarif,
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
      appBar: AppBar(title: Text(widget.matiere == null ? '${s.get('add')} ${s.get('matieres')}' : '${s.get('edit')} ${s.get('matieres')}')),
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
              TextFormField(
                controller: _tarifController,
                decoration: InputDecoration(labelText: s.get('tarif')),
                keyboardType: TextInputType.number,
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
