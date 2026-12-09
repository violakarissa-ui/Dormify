import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../models/dormitory_model.dart';

class EditProfilePage extends StatefulWidget {
  final String name;
  final String studentId;
  final String email;
  final String dormitory;
  final String roomNumber;

  const EditProfilePage({
    super.key,
    required this.name,
    required this.studentId,
    required this.email,
    required this.dormitory,
    required this.roomNumber,
  });

  @override
  State<EditProfilePage> createState() =>
      _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController studentIdController;
  late TextEditingController emailController;
  late TextEditingController roomController;

  String? selectedDormitory;

  final List<String> dormitories = DormitoryData.dormitories;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.name,
    );

    studentIdController = TextEditingController(
      text: widget.studentId,
    );

    emailController = TextEditingController(
      text: widget.email,
    );

    roomController = TextEditingController(
      text: widget.roomNumber,
    );

    selectedDormitory =
    dormitories.contains(widget.dormitory)
        ? widget.dormitory
        : null;
  }

  @override
  void dispose() {
    nameController.dispose();
    studentIdController.dispose();
    emailController.dispose();
    roomController.dispose();
    super.dispose();
  }

  Widget buildField(
      String label,
      TextEditingController controller,
      IconData icon,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $label';
          }

          if (label == 'Email' && !value.contains('@')) {
            return 'Please enter a valid email';
          }

          return null;
        },
      ),
    );
  }

  void saveProfile() {
    if (!formKey.currentState!.validate()) return;

    Navigator.pop(context, {
      'name': nameController.text.trim(),
      'studentId': studentIdController.text.trim(),
      'email': emailController.text.trim(),
      'dormitory': selectedDormitory!,
      'roomNumber': roomController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const CircleAvatar(
                radius: 45,
                backgroundColor: AppTheme.primary,
                child: Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 50,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Personal Information',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Update your profile information.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              buildField(
                'Full Name',
                nameController,
                Icons.person_outline,
              ),

              buildField(
                'Student ID',
                studentIdController,
                Icons.badge_outlined,
              ),

              buildField(
                'Email',
                emailController,
                Icons.email_outlined,
              ),

              DropdownButtonFormField<String>(
                initialValue: selectedDormitory,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Dormitory',
                  prefixIcon: Icon(Icons.apartment),
                ),
                items: dormitories.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedDormitory = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select dormitory';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              buildField(
                'Room Number',
                roomController,
                Icons.meeting_room_outlined,
              ),

              const SizedBox(height: 10),

              ElevatedButton.icon(
                onPressed: saveProfile,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Save Changes'),
              ),

              const SizedBox(height: 12),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}