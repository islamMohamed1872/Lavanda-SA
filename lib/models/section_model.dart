import 'package:lavanda/models/product_model.dart';

import 'category_model.dart';

class SectionModel {
  final CategoryModel category;
  final List<ProductModel> products;

  SectionModel({required this.category, required this.products});
}
