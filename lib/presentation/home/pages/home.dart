import 'package:ecommerce_app/presentation/home/widgets/categories.dart';
import 'package:ecommerce_app/presentation/home/widgets/header.dart';
import 'package:ecommerce_app/presentation/home/widgets/new_in.dart';
import 'package:ecommerce_app/presentation/home/widgets/search_field.dart';
import 'package:ecommerce_app/presentation/home/widgets/top_selling.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Header(),
            const SizedBox(height: 24),
            const SearchField(),
            const Categories(),
            const TopSelling(),
            NewIn(),
          ],
        ),
      ),
    );
  }
}

// import 'package:ecommerce_app/presentation/home/widgets/add_category_dialog.dart';
// import 'package:ecommerce_app/presentation/home/widgets/categories.dart';
// import 'package:ecommerce_app/presentation/home/widgets/header.dart';
// import 'package:ecommerce_app/presentation/home/widgets/search_field.dart';
// import 'package:flutter/material.dart';
//
// class HomePage extends StatelessWidget {
//   const HomePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: const SingleChildScrollView(
//         child: Column(children: [Header(), SizedBox(height: 24), SearchField(), Categories()]),
//       ),
//
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           showDialog(context: context, builder: (_) => const AddCategoryDialog());
//         },
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
