import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../auth/controllers/auth_controller.dart';
import '../controllers/category_controller.dart';
import '../widgets/category_card.dart';
import '../widgets/category_dialog.dart';

/// Categories screen — full CRUD with Obx-driven loading / error / empty
/// states and pull-to-refresh. Protected by [AuthGuardMiddleware].
class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CategoryController>();
    final auth = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: auth.logout,
          ),
        ],
      ),
      body: Obx(() {
        // Loading state
        if (controller.isLoading.value && controller.categories.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // Error state
        if (controller.errorMessage.value != null &&
            controller.categories.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 64),
                const SizedBox(height: 16),
                Text(
                  controller.errorMessage.value!,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: controller.loadCategories,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        // Empty state
        if (controller.categories.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.folder_open, size: 64),
                const SizedBox(height: 16),
                const Text('No categories yet.'),
                const SizedBox(height: 8),
                const Text('Tap + to add your first category.'),
              ],
            ),
          );
        }

        // Data state (with pull-to-refresh)
        return RefreshIndicator(
          onRefresh: controller.refreshCategories,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.categories.length,
            itemBuilder: (context, index) {
              final category = controller.categories[index];
              return CategoryCard(
                category: category,
                onEdit: () => _showEditDialog(controller, category.id, category.name),
                onDelete: () => _showDeleteDialog(controller, category.id, category.name),
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(controller),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _showAddDialog(CategoryController controller) async {
    final name = await Get.dialog<String>(
      const CategoryDialog(title: 'Add Category'),
    );
    if (name != null && name.isNotEmpty) {
      await controller.addCategory(name);
    }
  }

  Future<void> _showEditDialog(
    CategoryController controller,
    int id,
    String currentName,
  ) async {
    final name = await Get.dialog<String>(
      CategoryDialog(title: 'Edit Category', initialName: currentName),
    );
    if (name != null && name.isNotEmpty) {
      await controller.editCategory(id, name);
    }
  }

  Future<void> _showDeleteDialog(
    CategoryController controller,
    int id,
    String name,
  ) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Delete category?'),
        content: Text('Are you sure you want to delete "$name"?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.removeCategory(id);
    }
  }
}
