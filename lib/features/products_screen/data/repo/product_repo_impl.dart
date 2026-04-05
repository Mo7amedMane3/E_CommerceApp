import 'package:injectable/injectable.dart';

import '../../../../core/Api/error_handling.dart';
import '../../domain/repo/product_repo.dart';
import '../datasource/product_ds.dart';
import '../models/product_response.dart';

@Injectable(as: ProductRepo)
class ProductRepoImpl implements ProductRepo {
  ProductDs dataSource;

  ProductRepoImpl(this.dataSource);

  @override
  Future<ProductResponse> getProducts(String catID) async {
    try {
      var result = await dataSource.getProducts(catID);

      return result;
    } catch (e) {
      throw GeneralException(message: "Something went wrong");
    }
  }
}