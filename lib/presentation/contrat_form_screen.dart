import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:intl/intl.dart';
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';

class ContratFormScreen extends ConsumerStatefulWidget {
  final Contrat? contrat;
  const ContratFormScreen({super.key, this.contrat});

  @override
  ConsumerState<ContratFormScreen> createState() => _ContratFormScreenState();
}

class _ContratFormScreenState extends ConsumerState<ContratFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _moisAnneeController;
  int? _selectedProfId;
  int? _selectedEtablissementId;
  int? _selectedMatiereId;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _moisAnneeController = TextEditingController(text: widget.contrat?.moisAnnee ?? DateFormat('yyyy-MM').format(DateTime.now()));
    _selectedProfId = widget.contrat?.profId;
    _selectedEtablissementId = widget.contrat?.etablissementId;
    _selectedMatiereId = widget.contrat?.matiereId;
  }

  @override
  void dispose() {
    _moisAnneeController.dispose();
    super.dispose();
  }

  Future<void> _selectMonth(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      initialDatePickerMode: DatePickerMode.year,
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _moisAnneeController.text = DateFormat('yyyy-MM').format(picked);
      });
    }
  }

  void _save() async {
    if (_formKey.currentState!.validate() && 
        _selectedProfId != null && 
        _selectedEtablissementId != null && 
        _selectedMatiereId != null) {
      
      final repository = ref.read(repositoryProvider);
      if (widget.contrat == null) {
        await repository.addContrat(ContratsCompanion(
          moisAnnee: drift.Value(_moisAnneeController.text),
          profId: drift.Value(_selectedProfId!),
          etablissementId: drift.Value(_selectedEtablissementId!),
          matiereId: drift.Value(_selectedMatiereId!),
        ));
      } else {
        await repository.updateContrat(widget.contrat!.copyWith(
          moisAnnee: _moisAnneeController.text,
          profId: _selectedProfId!,
          etablissementId: _selectedEtablissementId!,
          matiereId: _selectedMatiereId!,
          updatedAt: DateTime.now(),
        ));
      }
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(sProvider);
    final profsAsync = ref.watch(profsStreamProvider);
    final etablissementsAsync = ref.watch(etablissementsStreamProvider);
    final matieresAsync = ref.watch(matieresStreamProvider);

    return Scaffold(
      appBar: AppBar(title: Text(widget.contrat == null ? '${s.get('add')} ${s.get('contrats')}' : '${s.get('edit')} ${s.get('contrats')}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              InkWell(
                onTap: () => _selectMonth(context),
                child: IgnorePointer(
                  child: TextFormField(
                    controller: _moisAnneeController,
                    decoration: InputDecoration(
                      labelText: s.get('month_year'),
                      suffixIcon: const Icon(Icons.calendar_month),
                    ),
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              profsAsync.when(
                data: (list) => DropdownButtonFormField<int>(
                  value: _selectedProfId,
                  decoration: InputDecoration(labelText: s.get('professors')),
                  items: list.map((p) => DropdownMenuItem(value: p.id, child: Text(p.username))).toList(),
                  onChanged: (v) => setState(() => _selectedProfId = v),
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text('Error'),
              ),
              const SizedBox(height: 16),
              etablissementsAsync.when(
                data: (list) => DropdownButtonFormField<int>(
                  value: _selectedEtablissementId,
                  decoration: InputDecoration(labelText: s.get('etablissements')),
                  items: list.map((e) => DropdownMenuItem(value: e.id, child: Text(e.nom))).toList(),
                  onChanged: (v) => setState(() => _selectedEtablissementId = v),
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text('Error'),
              ),
              const SizedBox(height: 16),
              matieresAsync.when(
                data: (list) => DropdownButtonFormField<int>(
                  value: _selectedMatiereId,
                  decoration: InputDecoration(labelText: s.get('matieres')),
                  items: list.map((m) => DropdownMenuItem(value: m.id, child: Text(m.nom))).toList(),
                  onChanged: (v) => setState(() => _selectedMatiereId = v),
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text('Error'),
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
