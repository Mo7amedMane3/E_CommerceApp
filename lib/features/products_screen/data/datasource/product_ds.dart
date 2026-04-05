import 'package:injectable/injectable.dart';

import '../../../../core/Api/api_manger.dart';
import '../../../../core/Api/endpoints..dart';
import '../models/product_response.dart';

abstract class ProductDs {
  Future<ProductResponse> getProducts(String catId);
}

@Injectable(as: ProductDs)
class ProductDSImpl implements ProductDs {
  ApiManager apiManager;

  ProductDSImpl(this.apiManager);

  @override
  Future<ProductResponse> getProducts(String catId) async {
    try {
      var result = await apiManager.get(
        Endpoints.products,
        queryParameters: {"category[in]": catId},
      );

      return ProductResponse.fromJson(result.data);
    } catch (e) {
      rethrow;
    }
  }
}