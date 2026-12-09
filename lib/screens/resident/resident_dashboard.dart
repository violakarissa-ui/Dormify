import 'profile_page.dart';
import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../models/report_model.dart';
import 'create_report_page.dart';
import 'my_reports_page.dart';
import 'report_detail_page.dart';

class ResidentDashboard extends StatefulWidget {
  const ResidentDashboard({super.key});

  @override
  State<ResidentDashboard> createState() =>
      _ResidentDashboardState();
}

class _ResidentDashboardState extends State<ResidentDashboard> {
  int selectedIndex = 0;

  Widget buildStatusCard(
      String title,
      String total,
      Color color,
      IconData icon,
      ) {
    return Expanded(
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon, color: color, size: 30),
              const SizedBox(height: 10),
              Text(
                total,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildReport(
      String title,
      String category,
      String date,
      String status,
      Color color,
      ) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFE8EFF7),
          child: Icon(
            Icons.description_outlined,
            color: AppTheme.primary,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text('$category\n$date'),
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildHome() {
    final pending = ReportData.reports
        .where((r) => r.status == 'Pending')
        .length;

    final processed = ReportData.reports
        .where((r) => r.status == 'Processed')
        .length;

    final completed = ReportData.reports
        .where((r) => r.status == 'Completed')
        .length;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back!',
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Dormify Resident',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Let us make your dormitory a better place.',
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Report Overview',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              buildStatusCard(
                'Pending',
                pending.toString(),
                Colors.orange,
                Icons.access_time,
              ),
              buildStatusCard(
                'Processed',
                processed.toString(),
                Colors.blue,
                Icons.sync,
              ),
              buildStatusCard(
                'Completed',
                completed.toString(),
                Colors.green,
                Icons.check_circle_outline,
              ),
            ],
          ),

          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                selectedIndex = 1;
              });
            },
            icon: const Icon(Icons.add),
            label: const Text('Create New Report'),
          ),

          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Reports',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    selectedIndex = 2;
                  });
                },
                child: const Text('View All'),
              ),
            ],
          ),

          const SizedBox(height: 12),

          if (ReportData.reports.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.assignment_outlined,
                      size: 60,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 12),
                    Text('No reports available'),
                  ],
                ),
              ),
            ),

          ...ReportData.reports.take(3).map((report) {
            final color = report.status == 'Completed'
                ? Colors.green
                : report.status == 'Processed'
                ? Colors.blue
                : Colors.orange;

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReportDetailPage(
                      report: report,
                    ),
                  ),
                );
              },
              child: buildReport(
                report.title,
                report.category,
                report.date,
                report.status,
                color,
              ),
            );
          }),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHome(),
      const CreateReportPage(),
      const MyReportsPage(),
      const ProfilePage(),
    ];

    final titles = [
      'Dormify',
      'Create Report',
      'My Reports',
      'Profile',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedIndex]),
        automaticallyImplyLeading: false,
      ),

      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primary,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            label: 'My Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}