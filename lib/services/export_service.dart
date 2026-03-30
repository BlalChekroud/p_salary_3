import 'dart:io';
import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:p_salary_3/data/database.dart';
import 'package:p_salary_3/repositories/app_repository.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class ExportService {
  // دالة موحدة لحفظ الملف في مكان مؤقت ثم مشاركته
  static Future<String?> _saveAndShare(String fileName, List<int> bytes) async {
    try {
      // 1. الحصول على مجلد المستندات الخاص بالتطبيق (مضمون الوصول)
      final directory = await getApplicationDocumentsDirectory();
      final filePath = "${directory.path}/$fileName";
      final file = File(filePath);
      
      // 2. كتابة البيانات
      await file.writeAsBytes(bytes);
      
      // 3. مشاركة الملف فوراً (وهذا يتيح للمستخدم حفظه في "Files" أو إرساله)
      await Share.shareXFiles([XFile(filePath)], text: fileName);
      
      return filePath;
    } catch (e) {
      debugPrint("Export Error: $e");
      return null;
    }
  }

  static Future<void> exportStudentsToExcel(String etabName, List<Student> students) async {
    var excelFile = Excel.createExcel();
    Sheet sheetObject = excelFile['Students_$etabName'];
    excelFile.delete('Sheet1');

    sheetObject.appendRow([TextCellValue('Name'), TextCellValue('Points')]);
    for (var student in students) {
      sheetObject.appendRow([TextCellValue(student.name), IntCellValue(student.points)]);
    }

    final bytes = excelFile.save();
    if (bytes != null) {
      final fileName = "students_${etabName.replaceAll(' ', '_')}.xlsx";
      await _saveAndShare(fileName, bytes);
    }
  }

  static Future<void> exportStudentsToPdf(String etabName, List<Student> students) async {
    final PdfDocument document = PdfDocument();
    final PdfPage page = document.pages.add();
    
    page.graphics.drawString(
      'Students of $etabName',
      PdfStandardFont(PdfFontFamily.helvetica, 20),
      bounds: const Rect.fromLTWH(0, 0, 500, 50),
    );

    double y = 60;
    for (var student in students) {
      page.graphics.drawString(
        '${student.name} : ${student.points} points',
        PdfStandardFont(PdfFontFamily.helvetica, 14),
        bounds: Rect.fromLTWH(0, y, 500, 30),
      );
      y += 25;
    }

    final List<int> bytes = await document.save();
    document.dispose();
    final fileName = "students_${etabName.replaceAll(' ', '_')}.pdf";
    await _saveAndShare(fileName, bytes);
  }

  static Future<void> exportReportsToExcel(List<MonthlySalaryReport> reports) async {
    var excelFile = Excel.createExcel();
    Sheet sheetObject = excelFile['Monthly_Reports'];
    excelFile.delete('Sheet1');

    sheetObject.appendRow([
      TextCellValue('Month'),
      TextCellValue('Establishment'),
      TextCellValue('Amount'),
      TextCellValue('Total Month'),
    ]);
    
    for (var report in reports) {
      for (var etab in report.etabSalaries) {
        sheetObject.appendRow([
          TextCellValue(report.month),
          TextCellValue(etab.etabName),
          DoubleCellValue(etab.amount),
          DoubleCellValue(report.totalAmount),
        ]);
      }
    }

    final bytes = excelFile.save();
    if (bytes != null) {
      await _saveAndShare("monthly_salary_reports.xlsx", bytes);
    }
  }

  static Future<void> exportReportsToPdf(List<MonthlySalaryReport> reports) async {
    final PdfDocument document = PdfDocument();
    final PdfPage page = document.pages.add();
    
    page.graphics.drawString(
      'Monthly Salary Reports',
      PdfStandardFont(PdfFontFamily.helvetica, 20),
      bounds: const Rect.fromLTWH(0, 0, 500, 50),
    );

    double y = 60;
    for (var report in reports) {
      page.graphics.drawString(
        'Month: ${report.month} - Total: ${report.totalAmount.toStringAsFixed(2)}',
        PdfStandardFont(PdfFontFamily.helvetica, 14, style: PdfFontStyle.bold),
        bounds: Rect.fromLTWH(0, y, 500, 30),
      );
      y += 20;
      for (var etab in report.etabSalaries) {
        page.graphics.drawString(
          '  ${etab.etabName}: ${etab.amount.toStringAsFixed(2)}',
          PdfStandardFont(PdfFontFamily.helvetica, 12),
          bounds: Rect.fromLTWH(0, y, 500, 25),
        );
        y += 20;
      }
      y += 10;
    }

    final List<int> bytes = await document.save();
    document.dispose();
    await _saveAndShare("monthly_salary_reports.pdf", bytes);
  }
}
