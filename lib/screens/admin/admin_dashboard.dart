import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../models/report_model.dart';
import '../auth/login_page.dart';
import 'manage_reports_page.dart';
import 'manage_categories_page.dart';
import 'manage_dormitories_page.dart';
import 'admin_profile_page.dart';
import 'admin_report_detail_page.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() =>
      _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int selectedIndex = 0;

  Color getStatusColor(String status) {
    if (status == 'Completed') {
      return Colors.green;
    } else if (status == 'Processed') {
      return Colors.blue;
    }

    return Colors.orange;
  }

  Widget buildStatCard(
      String title,
      int total,
      Color color,
      IconData icon,
      ) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: color.withValues(alpha: 0.12),
              child: Icon(
                icon,
                color: color,
                size: 26,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              total.toString(),
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMenu(
      String title,
      String subtitle,
      IconData icon,
      int index,
      ) {
    return Card(
      color: Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE8EFF7),
          child: Icon(
            icon,
            color: AppTheme.primary,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }

  Widget buildRecentReport(ReportModel report) {
    final color = getStatusColor(report.status);

    return Card(
      color: Colors.white,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFE8EFF7),
          child: Icon(
            Icons.assignment_outlined,
            color: AppTheme.primary,
          ),
        ),
        title: Text(
          report.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '${report.dormitory}\n${report.date}',
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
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
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  AdminReportDetailPage(report: report),
            ),
          );

          if (!mounted) return;

          setState(() {});
        },
      ),
    );
  }

  Widget buildHome() {
    final total = ReportData.reports.length;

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
      padding: const EdgeInsets.all(20),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.admin_panel_settings_outlined,
                  color: Colors.white,
                  size: 38,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Welcome back!',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 5),
                Text(
                  AdminProfileData.name,
                  style: const TextStyle(
                    fontSize: 26,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Manage and monitor dormitory complaints.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Report Statistics',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            mainAxisExtent: 150,
            children: [
              buildStatCard(
                'Total Reports',
                total,
                AppTheme.primary,
                Icons.assignment_outlined,
              ),
              buildStatCard(
                'Pending',
                pending,
                Colors.orange,
                Icons.access_time,
              ),
              buildStatCard(
                'Processed',
                processed,
                Colors.blue,
                Icons.sync,
              ),
              buildStatCard(
                'Completed',
                completed,
                Colors.green,
                Icons.check_circle_outline,
              ),
            ],
          ),

          const SizedBox(height: 24),

          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          buildMenu(
            'Manage Reports',
            'Review and respond to complaints',
            Icons.assignment_outlined,
            1,
          ),

          buildMenu(
            'Manage Categories',
            'Manage complaint categories',
            Icons.category_outlined,
            2,
          ),

          buildMenu(
            'Manage Dormitories',
            'Manage dormitory information',
            Icons.apartment,
            3,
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
                    selectedIndex = 1;
                  });
                },
                child: const Text('View All'),
              ),
            ],
          ),

          const SizedBox(height: 12),

          if (ReportData.reports.isEmpty)
            const Center(
              child: Text('No reports available'),
            ),

          ...ReportData.reports
              .take(3)
              .map(buildRecentReport),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Future<void> logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.logout,
            color: Colors.red,
            size: 40,
          ),
          title: const Text('Logout'),
          content: const Text(
            'Are you sure you want to logout?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHome(),
      const ManageReportsPage(),
      const ManageCategoriesPage(),
      const ManageDormitoriesPage(),
      const AdminProfilePage(),
    ];

    final titles = [
      'Admin Dashboard',
      'Manage Reports',
      'Manage Categories',
      'Manage Dormitories',
      'Admin Profile',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedIndex]),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primary,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        selectedFontSize: 11,
        unselectedFontSize: 10,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.apartment),
            label: 'Dormitories',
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