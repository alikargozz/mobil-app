import 'dart:convert';
import 'package:flutter/services.dart';

import '../models/product.dart';

class CatalogService {
  static const String _productsAssetPath = 'assets/data/products.json';

  Future<List<Product>> loadProducts() async {
    final rawJson = await rootBundle.loadString(_productsAssetPath);
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final items = decoded['data'] as List<dynamic>? ?? [];

    return items
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
