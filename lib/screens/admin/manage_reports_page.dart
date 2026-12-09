import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../models/report_model.dart';
import 'admin_report_detail_page.dart';

class ManageReportsPage extends StatefulWidget {
  const ManageReportsPage({super.key});

  @override
  State<ManageReportsPage> createState() =>
      _ManageReportsPageState();
}

class _ManageReportsPageState extends State<ManageReportsPage> {
  String selectedStatus = 'All';
  String searchQuery = '';

  final List<String> statuses = [
    'All',
    'Pending',
    'Processed',
    'Completed',
  ];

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

  List<ReportModel> get filteredReports {
    return ReportData.reports.where((report) {
      final matchesStatus =
          selectedStatus == 'All' ||
              report.status == selectedStatus;

      final query = searchQuery.toLowerCase();

      final matchesSearch =
          report.title.toLowerCase().contains(query) ||
              report.category.toLowerCase().contains(query) ||
              report.dormitory.toLowerCase().contains(query) ||
              report.id.toLowerCase().contains(query);

      return matchesStatus && matchesSearch;
    }).toList();
  }

  Future<void> openReport(ReportModel report) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AdminReportDetailPage(report: report),
      ),
    );

    if (!mounted) return;

    setState(() {});
  }

  Widget buildReportCard(ReportModel report) {
    final color = getStatusColor(report.status);

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => openReport(report),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '#${report.id}',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      report.status,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Text(
                report.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),

              const SizedBox(height: 8),

              Text('Category: ${report.category}'),

              const SizedBox(height: 6),

              Text(
                report.isAnonymous
                    ? 'Anonymous Report'
                    : '${report.dormitory} - Room ${report.roomNumber}',
              ),

              const SizedBox(height: 6),

              Text(
                report.date,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),

              const Divider(height: 24),

              Row(
                children: [
                  if (report.imagePath != null)
                    const Icon(
                      Icons.image_outlined,
                      color: AppTheme.primary,
                    ),

                  const Spacer(),

                  const Text(
                    'View Details',
                    style: TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(width: 5),

                  const Icon(
                    Icons.arrow_forward,
                    color: AppTheme.primary,
                    size: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reports = filteredReports;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'All Resident Reports',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.primary,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Review and manage dormitory complaints.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          TextField(
            decoration: const InputDecoration(
              hintText: 'Search reports...',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),

          const SizedBox(height: 16),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: statuses.map((status) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(status),
                    selected: selectedStatus == status,
                    selectedColor: AppTheme.primary,
                    labelStyle: TextStyle(
                      color: selectedStatus == status
                          ? Colors.white
                          : Colors.black87,
                    ),
                    onSelected: (value) {
                      setState(() {
                        selectedStatus = status;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 16),

          Text(
            '${reports.length} report(s) found',
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: reports.isEmpty
                ? const Center(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.assignment_outlined,
                    size: 65,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text('No reports found'),
                ],
              ),
            )
                : ListView.builder(
              itemCount: reports.length,
              itemBuilder: (context, index) {
                return buildReportCard(
                  reports[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}