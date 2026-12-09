import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../utils/app_theme.dart';
import '../../models/report_model.dart';
import '../../models/category_model.dart';
import '../../models/dormitory_model.dart';

class CreateReportPage extends StatefulWidget {
  const CreateReportPage({super.key});

  @override
  State<CreateReportPage> createState() =>
      _CreateReportPageState();
}

class _CreateReportPageState extends State<CreateReportPage> {
  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final roomController = TextEditingController();
  final descriptionController = TextEditingController();

  String? selectedCategory;
  String? selectedDormitory;

  bool isAnonymous = false;

  File? selectedImage;

  final ImagePicker picker = ImagePicker();

  final List<String> categories = CategoryData.categories;

  final List<String> dormitories = DormitoryData.dormitories;

  @override
  void dispose() {
    titleController.dispose();
    roomController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    try {
      final image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (!mounted || image == null) return;

      setState(() {
        selectedImage = File(image.path);
      });
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to select image'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> submitReport() async {
    if (!formKey.currentState!.validate()) return;

    final now = DateTime.now();

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    final newReport = ReportModel(
      id: 'R${now.microsecondsSinceEpoch}',
      title: titleController.text.trim(),
      category: selectedCategory!,
      dormitory: selectedDormitory!,
      roomNumber: roomController.text.trim(),
      description: descriptionController.text.trim(),
      date: '${now.day} ${months[now.month - 1]} ${now.year}',
      isAnonymous: isAnonymous,
      imagePath: selectedImage?.path,
      status: 'Pending',
    );

    ReportData.reports.insert(0, newReport);

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 55,
          ),
          title: const Text('Report Submitted'),
          content: const Text(
            'Your report has been submitted successfully. '
                'You can track its status in My Reports.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    formKey.currentState!.reset();

    titleController.clear();
    roomController.clear();
    descriptionController.clear();

    setState(() {
      selectedCategory = null;
      selectedDormitory = null;
      selectedImage = null;
      isAnonymous = false;
    });
  }

  Widget buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Create New Report',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tell us about the issue in your dormitory.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            buildLabel('Report Title'),

            TextFormField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: 'Enter report title',
                prefixIcon: Icon(Icons.title),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter report title';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            buildLabel('Category'),

            DropdownButtonFormField<String>(
              initialValue: selectedCategory,
              isExpanded: true,
              decoration: const InputDecoration(
                hintText: 'Select category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select category';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            buildLabel('Dormitory'),

            DropdownButtonFormField<String>(
              initialValue: selectedDormitory,
              isExpanded: true,
              decoration: const InputDecoration(
                hintText: 'Select dormitory',
                prefixIcon: Icon(Icons.apartment),
              ),
              items: dormitories.map((dormitory) {
                return DropdownMenuItem(
                  value: dormitory,
                  child: Text(dormitory),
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

            buildLabel('Room Number'),

            TextFormField(
              controller: roomController,
              decoration: const InputDecoration(
                hintText: 'Enter room number',
                prefixIcon: Icon(Icons.meeting_room_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter room number';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            buildLabel('Description'),

            TextFormField(
              controller: descriptionController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Describe your issue...',
                alignLabelWithHint: true,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter description';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            buildLabel('Upload Photo (Optional)'),

            InkWell(
              onTap: pickImage,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: selectedImage == null
                    ? const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate_outlined,
                      size: 45,
                      color: AppTheme.primary,
                    ),
                    SizedBox(height: 8),
                    Text('Tap to upload photo'),
                    SizedBox(height: 4),
                    Text(
                      'Select an image from gallery',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                )
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    selectedImage!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Text('Photo unavailable'),
                      );
                    },
                  ),
                ),
              ),
            ),

            if (selectedImage != null)
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    selectedImage = null;
                  });
                },
                icon: const Icon(Icons.delete_outline),
                label: const Text('Remove Photo'),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red,
                ),
              ),

            const SizedBox(height: 20),

            Card(
              color: Colors.white,
              child: SwitchListTile(
                title: const Text(
                  'Submit Anonymously',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Hide your room number from the admin view.',
                ),
                secondary: const Icon(
                  Icons.visibility_off_outlined,
                  color: AppTheme.primary,
                ),
                value: isAnonymous,
                activeThumbColor: AppTheme.primary,
                onChanged: (value) {
                  setState(() {
                    isAnonymous = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: submitReport,
              icon: const Icon(Icons.send_outlined),
              label: const Text('Submit Report'),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}