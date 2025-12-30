import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

abstract class CategoryFirebaseService {
  Future<Either> getCategories();
}

class CategoryFirebaseServiceImpl extends CategoryFirebaseService {
  @override
  Future<Either> getCategories() async {
    try {
      var categories = await FirebaseFirestore.instance.collection('Categories').get();
      return Right(categories.docs.map((e) => e.data()));
    } catch (e) {
      return Left("Plese try again");
    }
  }
}

//
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:dartz/dartz.dart';
// import 'package:ecommerce_app/data/category/models/category.dart';
//
// abstract class CategoryFirebaseService {
//   Future<Either<String, List<Map<String, dynamic>>>> getCategories();
//   Future<Either<String, String>> addCategory(CategoryModel category);
// }
//
// class CategoryFirebaseServiceImpl extends CategoryFirebaseService {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//   @override
//   Future<Either<String, List<Map<String, dynamic>>>> getCategories() async {
//     try {
//       final snapshot = await _firestore.collection('Categories').get();
//       return Right(snapshot.docs.map((e) => e.data()).toList());
//     } catch (e) {
//       return Left("Please try again");
//     }
//   }
//
//   // 🔹 ADD CATEGORY
//   @override
//   Future<Either<String, String>> addCategory(CategoryModel category) async {
//     try {
//       await _firestore.collection('Categories').add(category.toMap());
//       return const Right("Category added successfully");
//     } catch (e) {
//       return Left("Failed to add category");
//     }
//   }
// }
