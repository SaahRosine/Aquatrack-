import 'dart:convert';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/farm_models.dart';

class ReportExportService {
  /// Generates and opens a preview/print/download dialog for a pond harvest report PDF.
  static Future<void> exportProjectPdf(FarmProject project) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Text(
              'AquaTrack — ${project.name}',
              style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.Text('Species: ${project.species} | Location: ${project.location}'),
          pw.Text(
            'Start Date: ${project.startDate.day}/${project.startDate.month}/${project.startDate.year}',
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Summary Metrics',
            style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Bullet(text: 'Current Fish Count: ${project.currentFishCount}'),
          pw.Bullet(text: 'Total Feed Used: ${project.totalFeedKg.toStringAsFixed(1)} kg'),
          pw.Bullet(text: 'Total Weight Gain: ${project.totalWeightGainKg.toStringAsFixed(1)} kg'),
          pw.Bullet(
            text: 'FCR: ${project.fcr != null ? project.fcr!.toStringAsFixed(2) : 'N/A'}',
          ),
          pw.Bullet(text: 'Total Gain: ${project.totalGain.toStringAsFixed(0)} FCFA'),
          pw.Bullet(text: 'Total Loss: ${project.totalLoss.toStringAsFixed(0)} FCFA'),
          pw.Bullet(text: 'Net Profit: ${project.netProfit.toStringAsFixed(0)} FCFA'),
          pw.SizedBox(height: 16),
          pw.Text(
            'Daily Entries',
            style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.TableHelper.fromTextArray(
            headers: ['Date', 'Feed (kg)', 'Gain (kg)', 'Dead', 'Gain (FCFA)', 'Loss (FCFA)'],
            data: project.entries
                .map(
                  (e) => [
                    '${e.date.day}/${e.date.month}/${e.date.year}',
                    e.feedKgBought.toStringAsFixed(1),
                    e.fishWeightGainKg.toStringAsFixed(1),
                    '${e.fishDead}',
                    e.dailyGain.toStringAsFixed(0),
                    e.dailyLoss.toStringAsFixed(0),
                  ],
                )
                .toList(),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name: 'AquaTrack_${project.name.replaceAll(' ', '_')}_Report.pdf',
    );
  }

  /// Generates and shares/downloads a CSV file compatible with Excel and Google Sheets.
  static Future<void> exportProjectCsv(FarmProject project) async {
    final buffer = StringBuffer();

    // Header summary
    buffer.writeln('AquaTrack Report,${_csvEscape(project.name)}');
    buffer.writeln('Species,${_csvEscape(project.species)}');
    buffer.writeln('Location,${_csvEscape(project.location)}');
    buffer.writeln('Current Fish Count,${project.currentFishCount}');
    buffer.writeln('Total Feed (kg),${project.totalFeedKg.toStringAsFixed(1)}');
    buffer.writeln('Total Weight Gain (kg),${project.totalWeightGainKg.toStringAsFixed(1)}');
    buffer.writeln('FCR,${project.fcr != null ? project.fcr!.toStringAsFixed(2) : 'N/A'}');
    buffer.writeln('Total Gain (FCFA),${project.totalGain.toStringAsFixed(0)}');
    buffer.writeln('Total Loss (FCFA),${project.totalLoss.toStringAsFixed(0)}');
    buffer.writeln('Net Profit (FCFA),${project.netProfit.toStringAsFixed(0)}');
    buffer.writeln();

    // Table headers
    buffer.writeln(
      'Date,Feed (kg),Weight Gain (kg),Fish Added,Fish Sold,Fish Dead,pH,Temp (C),Gain (FCFA),Loss (FCFA),Note',
    );

    // Rows
    for (final e in project.entries) {
      final dateStr = '${e.date.day}/${e.date.month}/${e.date.year}';
      buffer.writeln(
        [
          dateStr,
          e.feedKgBought.toStringAsFixed(1),
          e.fishWeightGainKg.toStringAsFixed(1),
          e.fishAdded,
          e.fishSold,
          e.fishDead,
          e.phLevel.toStringAsFixed(1),
          e.temperatureC.toStringAsFixed(1),
          e.dailyGain.toStringAsFixed(0),
          e.dailyLoss.toStringAsFixed(0),
          _csvEscape(e.note),
        ].join(','),
      );
    }

    final bytes = Uint8List.fromList(utf8.encode(buffer.toString()));
    final fileName = 'AquaTrack_${project.name.replaceAll(' ', '_')}_Report.csv';

    await Printing.sharePdf(bytes: bytes, filename: fileName);
  }

  static String _csvEscape(String value) {
    final escaped = value.replaceAll('"', '""');
    return '"$escaped"';
  }
}