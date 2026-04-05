import 'package:dio/dio.dart' show Options;
import 'package:ecommerce_app/core/Api/endpoints..dart' show Endpoints;
import 'package:injectable/injectable.dart';

import '../../../../core/Api/api_manger.dart';
import '../../../../core/caching/cache_helper.dart';
import '../models/cart_response.dart';

abstract class CartDs {
  Future<bool> addToCart(String productId);

  Future<CartResponse> getCartDetails();
}

@Injectable(as: CartDs)
class CartDsImpl implements CartDs {
  ApiManager apiManager;
  CacheHelper _cacheHelper;

  CartDsImpl(this.apiManager, this._cacheHelper);

  @override
  Future<bool> addToCart(String productId) async {
    try {
      var res = await apiManager.post(
        Endpoints.cart,
        data: {"productId": productId},

        options: Options(
          headers: {"token": _cacheHelper.getString("token") ?? ""},
        ),
      );

      if (res.data['status'] == "success") {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CartResponse> getCartDetails() async {
    try {
      var res = await apiManager.get(
        Endpoints.cart,
        options: Options(
          headers: {"token": _cacheHelper.getString("token") ?? ""},
        ),
      );

      return CartResponse.fromJson(res.data);
    } catch (e) {
      rethrow;
    }
  }
}