import 'package:flutter/material.dart';
import '../../models/report_model.dart';
import '../../utils/app_theme.dart';
import 'report_detail_page.dart';

class MyReportsPage extends StatefulWidget {
  const MyReportsPage({super.key});

  @override
  State<MyReportsPage> createState() => _MyReportsPageState();
}

class _MyReportsPageState extends State<MyReportsPage> {
  String selectedStatus = 'All';
  String searchQuery = '';

  final List<String> statuses = [
    'All',
    'Pending',
    'Processed',
    'Completed',
  ];

  Color getStatusColor(String status) {
    if (status == 'Completed') {
      return Colors.green;
    } else if (status == 'Processed') {
      return Colors.blue;
    }
    return Colors.orange;
  }

  List<ReportModel> get filteredReports {
    return ReportData.reports.where((report) {
      final matchStatus =
          selectedStatus == 'All' ||
              report.status == selectedStatus;

      final query = searchQuery.toLowerCase();

      final matchSearch =
          report.title.toLowerCase().contains(query) ||
              report.category.toLowerCase().contains(query);

      return matchStatus && matchSearch;
    }).toList();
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
            'My Reports',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppTheme.primary,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Track and manage your submitted reports.',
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
                final isSelected = selectedStatus == status;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(status),
                    selected: isSelected,
                    selectedColor: AppTheme.primary,
                    showCheckmark: false,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : AppTheme.primary,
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
            '${reports.length} Reports Found',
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
                    size: 70,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 15),
                  Text('No reports found'),
                ],
              ),
            )
                : ListView.builder(
              itemCount: reports.length,
              itemBuilder: (context, index) {
                final report = reports[index];
                final color =
                getStatusColor(report.status);

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(
                    bottom: 14,
                  ),
                  child: InkWell(
                    borderRadius:
                    BorderRadius.circular(12),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ReportDetailPage(
                                report: report,
                              ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                '#${report.id}',
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: color.withValues(
                                    alpha: 0.12,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(20),
                                ),
                                child: Text(
                                  report.status,
                                  style: TextStyle(
                                    color: color,
                                    fontWeight:
                                    FontWeight.bold,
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
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(report.category),
                          const SizedBox(height: 5),
                          Text(report.dormitory),

                          const Divider(height: 24),

                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 15,
                                color: Colors.grey,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  report.date,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const Text(
                                'View Detail',
                                style: TextStyle(
                                  color: AppTheme.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right,
                                color: AppTheme.primary,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}