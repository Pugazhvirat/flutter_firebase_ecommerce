// import 'package:ecommerce_app/data/category/models/category.dart';
// import 'package:ecommerce_app/data/category/source/category_firebase_service.dart';
// import 'package:flutter/material.dart';
//
// class AddCategoryDialog extends StatefulWidget {
//   const AddCategoryDialog({super.key});
//
//   @override
//   State<AddCategoryDialog> createState() => _AddCategoryDialogState();
// }
//
// class _AddCategoryDialogState extends State<AddCategoryDialog> {
//   final _titleController = TextEditingController();
//   final _idController = TextEditingController();
//   final _imageController = TextEditingController();
//
//   bool isLoading = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: const Text("Add Category"),
//       content: SingleChildScrollView(
//         child: Column(
//           children: [
//             TextField(
//               controller: _titleController,
//               decoration: const InputDecoration(labelText: "Title"),
//             ),
//             TextField(
//               controller: _idController,
//               decoration: const InputDecoration(labelText: "Category ID"),
//             ),
//             TextField(
//               controller: _imageController,
//               decoration: const InputDecoration(labelText: "Image URL"),
//             ),
//           ],
//         ),
//       ),
//       actions: [
//         TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
//         ElevatedButton(
//           onPressed: isLoading ? null : _submit,
//           child: isLoading
//               ? const SizedBox(
//                   height: 20,
//                   width: 20,
//                   child: CircularProgressIndicator(strokeWidth: 2),
//                 )
//               : const Text("Add"),
//         ),
//       ],
//     );
//   }
//
//   Future<void> _submit() async {
//     setState(() => isLoading = true);
//
//     final category = CategoryModel(
//       title: _titleController.text,
//       categoryId: _idController.text,
//       image: _imageController.text,
//     );
//
//     final result = await CategoryFirebaseServiceImpl().addCategory(category);
//
//     result.fold(
//       (error) {
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
//       },
//       (success) {
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(success)));
//         Navigator.pop(context);
//       },
//     );
//
//     setState(() => isLoading = false);
//   }
// }
