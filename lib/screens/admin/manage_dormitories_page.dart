import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../models/dormitory_model.dart';

class ManageDormitoriesPage extends StatefulWidget {
  const ManageDormitoriesPage({super.key});

  @override
  State<ManageDormitoriesPage> createState() =>
      _ManageDormitoriesPageState();
}

class _ManageDormitoriesPageState
    extends State<ManageDormitoriesPage> {
  String searchQuery = '';

  List<String> get dormitories => DormitoryData.dormitories;

  Future<void> showDormitoryDialog({
    String? oldDormitory,
  }) async {
    String name = oldDormitory ?? '';
    final formKey = GlobalKey<FormState>();
    final isEditing = oldDormitory != null;

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            isEditing ? 'Edit Dormitory' : 'Add Dormitory',
          ),
          content: Form(
            key: formKey,
            child: TextFormField(
              initialValue: name,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Dormitory Name',
                prefixIcon: Icon(Icons.apartment),
              ),
              onChanged: (value) {
                name = value;
              },
              validator: (value) {
                final input = value?.trim() ?? '';

                if (input.isEmpty) {
                  return 'Please enter dormitory name';
                }

                final exists = dormitories.any(
                      (item) =>
                  item != oldDormitory &&
                      item.toLowerCase() == input.toLowerCase(),
                );

                if (exists) {
                  return 'Dormitory already exists';
                }

                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, name.trim());
                }
              },
              child: Text(isEditing ? 'Save Changes' : 'Add'),
            ),
          ],
        );
      },
    );

    if (!mounted || result == null) return;

    setState(() {
      if (isEditing) {
        final index = dormitories.indexOf(oldDormitory!);

        if (index >= 0) {
          dormitories[index] = result;
        }
      } else {
        dormitories.add(result);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEditing
              ? 'Dormitory updated successfully'
              : 'Dormitory added successfully',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> deleteDormitory(String dormitory) async {
    if (dormitories.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('At least one dormitory is required'),
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.delete_outline,
            color: Colors.red,
            size: 40,
          ),
          title: const Text('Delete Dormitory'),
          content: Text(
            'Are you sure you want to delete "$dormitory"?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) return;

    setState(() {
      dormitories.remove(dormitory);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Dormitory deleted successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredDormitories = dormitories.where(
          (item) => item.toLowerCase().contains(
        searchQuery.toLowerCase(),
      ),
    ).toList();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Dormitory Management',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Manage available dormitory information.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.apartment,
                  color: Colors.white,
                  size: 40,
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Dormitories',
                      style: TextStyle(color: Colors.white70),
                    ),
                    Text(
                      '${dormitories.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => showDormitoryDialog(),
            icon: const Icon(Icons.add),
            label: const Text('Add New Dormitory'),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search dormitories...',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
          const SizedBox(height: 16),
          Expanded(
            child: filteredDormitories.isEmpty
                ? const Center(
              child: Text('No dormitories found'),
            )
                : ListView.builder(
              itemCount: filteredDormitories.length,
              itemBuilder: (context, index) {
                final dormitory = filteredDormitories[index];

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFE8EFF7),
                      child: Icon(
                        Icons.apartment,
                        color: AppTheme.primary,
                      ),
                    ),
                    title: Text(
                      dormitory,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: const Text('Dormitory'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Edit',
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: Colors.blue,
                          ),
                          onPressed: () => showDormitoryDialog(
                            oldDormitory: dormitory,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: () => deleteDormitory(
                            dormitory,
                          ),
                        ),
                      ],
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