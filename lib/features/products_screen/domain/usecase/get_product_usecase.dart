import 'package:injectable/injectable.dart';

import '../../data/models/product_response.dart';
import '../repo/product_repo.dart';

@injectable
class GetProductsUseCase {
  ProductRepo repo;

  GetProductsUseCase(this.repo);

  Future<ProductResponse> call(String catID) => repo.getProducts(catID);
}