import '../../data/models/product_response.dart';

abstract class ProductRepo {
  Future<ProductResponse> getProducts(String catID);
}