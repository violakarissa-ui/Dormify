import 'dart:io';
import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../models/report_model.dart';

class AdminReportDetailPage extends StatefulWidget {
  final ReportModel report;

  const AdminReportDetailPage({
    super.key,
    required this.report,
  });

  @override
  State<AdminReportDetailPage> createState() =>
      _AdminReportDetailPageState();
}

class _AdminReportDetailPageState
    extends State<AdminReportDetailPage> {

  late String selectedStatus;
  late TextEditingController responseController;

  final List<String> statuses = [
    'Pending',
    'Processed',
    'Completed',
  ];

  @override
  void initState() {
    super.initState();

    selectedStatus = widget.report.status;

    responseController = TextEditingController(
      text: widget.report.response,
    );
  }

  @override
  void dispose() {
    responseController.dispose();
    super.dispose();
  }

  Color getStatusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'Processed':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  Widget buildInformation(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void saveChanges() {
    widget.report.status = selectedStatus;

    widget.report.response =
        responseController.text.trim();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 55,
          ),

          title: const Text('Report Updated'),

          content: const Text(
            'The report status and response have been '
                'updated successfully.',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context, true);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final report = widget.report;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Report Detail'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    '#${report.id}',
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    report.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      report.status,
                      style: TextStyle(
                        color: getStatusColor(report.status),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Report Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    buildInformation(
                      'Category',
                      report.category,
                    ),

                    buildInformation(
                      'Dormitory',
                      report.dormitory,
                    ),

                    buildInformation(
                      'Room Number',
                      report.isAnonymous
                          ? 'Hidden'
                          : report.roomNumber,
                    ),

                    buildInformation(
                      'Submitted Date',
                      report.date,
                    ),

                    buildInformation(
                      'Report Type',
                      report.isAnonymous
                          ? 'Anonymous'
                          : 'Regular Report',
                    ),

                    const Divider(),

                    const SizedBox(height: 12),

                    buildInformation(
                      'Description',
                      report.description,
                    ),
                  ],
                ),
              ),
            ),

            if (report.imagePath != null &&
                report.imagePath!.isNotEmpty) ...[
              const SizedBox(height: 24),

              const Text(
                'Attached Photo',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(report.imagePath!),
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 150,
                      color: Colors.white,
                      child: const Center(
                        child: Text('Photo unavailable'),
                      ),
                    );
                  },
                ),
              ),
            ],

            const SizedBox(height: 24),

            const Text(
              'Update Report Status',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              initialValue: selectedStatus,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Report Status',
                prefixIcon: Icon(Icons.sync),
              ),

              items: statuses.map((status) {
                return DropdownMenuItem(
                  value: status,
                  child: Text(
                    status,
                    style: TextStyle(
                      color: getStatusColor(status),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),

              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedStatus = value;
                  });
                }
              },
            ),

            const SizedBox(height: 24),

            const Text(
              'Administrator Response',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: responseController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Write a response to the resident...',
                alignLabelWithHint: true,
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: saveChanges,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Save Changes'),
            ),

            const SizedBox(height: 12),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}