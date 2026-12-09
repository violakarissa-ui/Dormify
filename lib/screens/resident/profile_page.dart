import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../auth/login_page.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static String name = 'Dormify Resident';
  static String studentId = '31202500001';
  static String email = 'resident@dormify.com';
  static String dormitory = 'West Female Dormitory';
  static String roomNumber = '201';

  Future<void> editProfile() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfilePage(
          name: name,
          studentId: studentId,
          email: email,
          dormitory: dormitory,
          roomNumber: roomNumber,
        ),
      ),
    );

    if (!mounted) return;

    if (result != null) {
      setState(() {
        name = result['name']!;
        studentId = result['studentId']!;
        email = result['email']!;
        dormitory = result['dormitory']!;
        roomNumber = result['roomNumber']!;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void logout() {
    showDialog(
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
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                      (route) => false,
                );
              },
              child: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget buildInformation(
      String title,
      String value,
      IconData icon,
      ) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 4,
      ),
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
          fontSize: 13,
          color: Colors.grey,
        ),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
    );
  }

  void showAboutDormify() {
    showAboutDialog(
      context: context,
      applicationName: 'Dormify',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.apartment_rounded,
        size: 50,
        color: AppTheme.primary,
      ),
      children: const [
        Text(
          'Dormify is a dormitory complaint management '
              'application that helps residents submit reports '
              'and track their progress.',
        ),
        SizedBox(height: 12),
        Text('Better Dorm, Better Living.'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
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
              children: [
                const CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 55,
                    color: AppTheme.primary,
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  email,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Resident',
                    style: TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: editProfile,
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Edit Profile'),
          ),

          const SizedBox(height: 24),

          const Text(
            'Personal Information',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Card(
            color: Colors.white,
            child: Column(
              children: [
                buildInformation(
                  'Full Name',
                  name,
                  Icons.person_outline,
                ),

                const Divider(height: 1),

                buildInformation(
                  'Student ID',
                  studentId,
                  Icons.badge_outlined,
                ),

                const Divider(height: 1),

                buildInformation(
                  'Email',
                  email,
                  Icons.email_outlined,
                ),

                const Divider(height: 1),

                buildInformation(
                  'Dormitory',
                  dormitory,
                  Icons.apartment,
                ),

                const Divider(height: 1),

                buildInformation(
                  'Room Number',
                  roomNumber,
                  Icons.meeting_room_outlined,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Settings',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Card(
            color: Colors.white,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.info_outline,
                    color: AppTheme.primary,
                  ),
                  title: const Text('About Dormify'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: showAboutDormify,
                ),

                const Divider(height: 1),

                ListTile(
                  leading: const Icon(
                    Icons.logout,
                    color: Colors.red,
                  ),
                  title: const Text(
                    'Logout',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: Colors.red,
                  ),
                  onTap: logout,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Dormify v1.0.0',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Better Dorm, Better Living.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}