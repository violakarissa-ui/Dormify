import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../models/category_model.dart';

class ManageCategoriesPage extends StatefulWidget {
  const ManageCategoriesPage({super.key});

  @override
  State<ManageCategoriesPage> createState() =>
      _ManageCategoriesPageState();
}

class _ManageCategoriesPageState
    extends State<ManageCategoriesPage> {

  String searchQuery = '';

  List<String> get categories => CategoryData.categories;

  Future<void> showCategoryDialog({String? oldCategory}) async {
    String categoryName = oldCategory ?? '';

    final formKey = GlobalKey<FormState>();
    final isEditing = oldCategory != null;

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            isEditing ? 'Edit Category' : 'Add Category',
          ),

          content: Form(
            key: formKey,
            child: TextFormField(
              initialValue: categoryName,
              autofocus: true,

              decoration: const InputDecoration(
                labelText: 'Category Name',
                hintText: 'Enter category name',
                prefixIcon: Icon(Icons.category_outlined),
              ),

              onChanged: (value) {
                categoryName = value;
              },

              validator: (value) {
                final name = value?.trim() ?? '';

                if (name.isEmpty) {
                  return 'Please enter category name';
                }

                final exists = categories.any(
                      (category) =>
                  category != oldCategory &&
                      category.toLowerCase() ==
                          name.toLowerCase(),
                );

                if (exists) {
                  return 'Category already exists';
                }

                return null;
              },
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) {
                  return;
                }

                Navigator.pop(
                  dialogContext,
                  categoryName.trim(),
                );
              },

              child: Text(
                isEditing ? 'Save Changes' : 'Add',
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || result == null) return;

    setState(() {
      if (isEditing) {
        final index = categories.indexOf(oldCategory!);

        if (index >= 0) {
          categories[index] = result;
        }
      } else {
        categories.add(result);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEditing
              ? 'Category updated successfully'
              : 'Category added successfully',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }
  void deleteCategory(String category) {
    if (categories.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('At least one category is required'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.delete_outline,
            color: Colors.red,
            size: 40,
          ),

          title: const Text('Delete Category'),

          content: Text(
            'Are you sure you want to delete "$category"?',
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
                setState(() {
                  categories.remove(category);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Category deleted successfully',
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              },

              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredCategories = categories.where(
          (category) => category.toLowerCase().contains(
        searchQuery.toLowerCase(),
      ),
    ).toList();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Report Categories',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.primary,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Manage available complaint categories.',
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
                  Icons.category_outlined,
                  color: Colors.white,
                  size: 40,
                ),

                const SizedBox(width: 16),

                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Categories',
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),

                    Text(
                      '${categories.length}',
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
            onPressed: () => showCategoryDialog(),
            icon: const Icon(Icons.add),
            label: const Text('Add New Category'),
          ),

          const SizedBox(height: 16),

          TextField(
            decoration: const InputDecoration(
              hintText: 'Search categories...',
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
            child: filteredCategories.isEmpty
                ? const Center(
              child: Text('No categories found'),
            )
                : ListView.builder(
              itemCount: filteredCategories.length,
              itemBuilder: (context, index) {
                final category =
                filteredCategories[index];

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(
                    bottom: 10,
                  ),

                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor:
                      Color(0xFFE8EFF7),
                      child: Icon(
                        Icons.category_outlined,
                        color: AppTheme.primary,
                      ),
                    ),

                    title: Text(
                      category,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Edit',
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: Colors.blue,
                          ),
                          onPressed: () {
                            showCategoryDialog(
                              oldCategory: category,
                            );
                          },
                        ),

                        IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            deleteCategory(category);
                          },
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