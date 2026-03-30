import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:p_salary_3/providers/providers.dart';
import 'package:p_salary_3/providers/settings_provider.dart';
import 'package:p_salary_3/repositories/app_repository.dart';
import 'package:p_salary_3/services/export_service.dart';

final monthlyReportsProvider = StreamProvider<List<MonthlySalaryReport>>((ref) {
  return ref.watch(repositoryProvider).watchMonthlySalaries();
});

class ReportScreen extends ConsumerWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(sProvider);
    final reportsAsync = ref.watch(monthlyReportsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.get('monthly_report')),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.download),
            tooltip: s.get('export'),
            onSelected: (value) async {
              final reports = await ref.read(monthlyReportsProvider.future);
              if (reports.isNotEmpty) {
                if (value == 'pdf') {
                  await ExportService.exportReportsToPdf(reports);
                } else {
                  await ExportService.exportReportsToExcel(reports);
                }
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'pdf', child: Text(s.get('export_pdf'))),
              PopupMenuItem(value: 'excel', child: Text(s.get('export_excel'))),
            ],
          ),
        ],
      ),
      body: reportsAsync.when(
        data: (reports) {
          if (reports.isEmpty) return Center(child: Text(s.get('no_data')));
          
          return ListView.builder(
            itemCount: reports.length,
            itemBuilder: (context, index) {
              final report = reports[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: ExpansionTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(
                    '${s.get('month_year')}: ${report.month}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${s.get('total_salary')}: ${report.totalAmount.toStringAsFixed(2)}',
                    style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
                  ),
                  children: report.etabSalaries.map((etab) {
                    return ListTile(
                      title: Text(etab.etabName),
                      trailing: Text(etab.amount.toStringAsFixed(2)),
                    );
                  }).toList(),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
