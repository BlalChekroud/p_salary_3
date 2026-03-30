import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:intl/intl.dart';
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';

class SeanceFormScreen extends ConsumerStatefulWidget {
  final Contrat contrat;
  final Seance? seance;
  const SeanceFormScreen({super.key, required this.contrat, this.seance});

  @override
  ConsumerState<SeanceFormScreen> createState() => _SeanceFormScreenState();
}

class _SeanceFormScreenState extends ConsumerState<SeanceFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nbrHeuresController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    // Default value changed to '2' instead of '1.0'
    _nbrHeuresController = TextEditingController(text: widget.seance?.nbrHeures.toString() ?? '2');
    _selectedDate = widget.seance?.date ?? DateTime.now();
  }

  @override
  void dispose() {
    _nbrHeuresController.dispose();
    super.dispose();
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      final repository = ref.read(repositoryProvider);
      // Default fallback changed to 2.0
      final nbrHeures = double.tryParse(_nbrHeuresController.text) ?? 2.0;

      if (widget.seance == null) {
        await repository.addSeance(SeancesCompanion(
          contratId: drift.Value(widget.contrat.id),
          date: drift.Value(_selectedDate),
          nbrHeures: drift.Value(nbrHeures),
        ));
      } else {
        await repository.updateSeance(widget.seance!.copyWith(
          date: _selectedDate,
          nbrHeures: nbrHeures,
          updatedAt: DateTime.now(),
        ));
      }
      if (mounted) Navigator.pop(context);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(sProvider);
    return Scaffold(
      appBar: AppBar(title: Text(widget.seance == null ? s.get('add_seance') : s.get('edit_seance'))),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              ListTile(
                title: Text(s.get('date')),
                subtitle: Text(DateFormat('yyyy-MM-dd').format(_selectedDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDate,
              ),
              TextFormField(
                controller: _nbrHeuresController,
                decoration: InputDecoration(labelText: s.get('nbr_heures')),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 30),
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
