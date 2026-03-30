import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:file_picker/file_picker.dart';
import 'package:excel/excel.dart' as excel;
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';
import 'package:p_salary_3/presentation/widgets/confirm_dialog.dart';
import 'package:p_salary_3/services/export_service.dart';

class StudentListScreen extends ConsumerStatefulWidget {
  const StudentListScreen({super.key});

  @override
  ConsumerState<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends ConsumerState<StudentListScreen> {
  int? _selectedEtabId;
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
    final prof = ref.watch(loggedInProfProvider);
    final etabsAsync = ref.watch(etablissementsStreamProvider);

    if (prof == null) return const Center(child: Text('Please Login'));

    return Scaffold(
      appBar: AppBar(
        title: Text(s.get('students')),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: etabsAsync.when(
                  data: (list) {
                    if (list.isEmpty) return const SizedBox();
                    return DropdownButtonFormField<int>(
                      value: _selectedEtabId ?? (list.isNotEmpty ? list.first.id : null),
                      decoration: InputDecoration(
                        labelText: s.get('etablissements'),
                        border: const OutlineInputBorder(),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      items: list.map((e) => DropdownMenuItem(value: e.id, child: Text(e.nom))).toList(),
                      onChanged: (v) => setState(() => _selectedEtabId = v),
                    );
                  },
                  loading: () => const LinearProgressIndicator(),
                  error: (_, __) => const Text('Error'),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: "Search students...",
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
            ],
          ),
        ),
        actions: [
          if (_selectedEtabId != null)
            PopupMenuButton<String>(
              icon: const Icon(Icons.download),
              tooltip: s.get('export'),
              onSelected: (value) async {
                final students = await ref.read(studentsByEtabStreamProvider(_selectedEtabId!).future);
                final etabs = await ref.read(etablissementsStreamProvider.future);
                final etabName = etabs.firstWhere((e) => e.id == _selectedEtabId).nom;
                
                if (value == 'pdf') {
                  await ExportService.exportStudentsToPdf(etabName, students);
                } else {
                  await ExportService.exportStudentsToExcel(etabName, students);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 'pdf', child: Text(s.get('export_pdf'))),
                PopupMenuItem(value: 'excel', child: Text(s.get('export_excel'))),
              ],
            ),
          IconButton(
            icon: const Icon(Icons.file_upload),
            tooltip: s.get('import_file'),
            onPressed: _selectedEtabId == null ? null : () => _importStudents(context, ref, prof.id, _selectedEtabId!),
          ),
        ],
      ),
      body: _selectedEtabId == null 
        ? Center(child: Text(s.get('no_data')))
        : ref.watch(studentsByEtabStreamProvider(_selectedEtabId!)).when(
            data: (list) {
              final filteredList = list.where((student) => 
                student.name.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
              
              if (filteredList.isEmpty) return const Center(child: Text("No students found"));

              return ListView.builder(
                itemCount: filteredList.length,
                itemBuilder: (context, index) {
                  final student = filteredList[index];
                  return ListTile(
                    leading: CircleAvatar(child: Text('${student.id}')),
                    title: Text(student.name),
                    subtitle: Text('${s.get('points')}: ${student.points}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Colors.green),
                          onPressed: () => ref.read(repositoryProvider).db.updateStudent(
                            student.copyWith(points: student.points + 1),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.remove_circle, color: Colors.red),
                          onPressed: () => ref.read(repositoryProvider).db.updateStudent(
                            student.copyWith(points: student.points - 1),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.grey),
                          onPressed: () async {
                            if (await showConfirmDelete(context, ref)) {
                              ref.read(repositoryProvider).db.deleteStudent(student);
                            }
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Error: $err')),
          ),
      floatingActionButton: FloatingActionButton(
        onPressed: _selectedEtabId == null ? null : () => _showAddStudentDialog(context, ref, prof.id, _selectedEtabId!),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _importStudents(BuildContext context, WidgetRef ref, int profId, int etabId) async {
    final s = ref.read(sProvider);
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'pdf'],
    );

    if (result != null) {
      File file = File(result.files.single.path!);
      try {
        List<String> names = [];
        if (file.path.endsWith('.xlsx')) {
          var bytes = file.readAsBytesSync();
          var decoder = excel.Excel.decodeBytes(bytes);
          for (var table in decoder.tables.keys) {
            for (var row in decoder.tables[table]!.rows) {
              if (row.isNotEmpty && row[0] != null) {
                names.add(row[0]!.value.toString());
              }
            }
          }
        } else if (file.path.endsWith('.pdf')) {
          final PdfDocument document = PdfDocument(inputBytes: file.readAsBytesSync());
          String text = PdfTextExtractor(document).extractText();
          names = text.split('\n').where((name) => name.trim().isNotEmpty).toList();
          document.dispose();
        }

        final db = ref.read(repositoryProvider).db;
        for (var name in names) {
          await db.insertStudent(StudentsCompanion(
            name: drift.Value(name.trim()),
            profId: drift.Value(profId),
            etablissementId: drift.Value(etabId),
          ));
        }
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.get('import_success'))));
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.get('import_error'))));
        }
      }
    }
  }

  void _showAddStudentDialog(BuildContext context, WidgetRef ref, int profId, int etabId) {
    final s = ref.read(sProvider);
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.get('add')),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: s.get('name')),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(s.get('cancel'))),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                ref.read(repositoryProvider).db.insertStudent(StudentsCompanion(
                  name: drift.Value(controller.text),
                  profId: drift.Value(profId),
                  etablissementId: drift.Value(etabId),
                ));
                Navigator.pop(context);
              }
            },
            child: Text(s.get('add')),
          ),
        ],
      ),
    );
  }
}

final studentsByEtabStreamProvider = StreamProvider.family<List<Student>, int>((ref, etabId) {
  return ref.watch(repositoryProvider).db.watchStudentsByEtab(etabId);
});
