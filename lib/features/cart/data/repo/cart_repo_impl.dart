import 'package:injectable/injectable.dart';

import '../../../../core/Api/error_handling.dart';
import '../../domain/repo/cart_repo.dart';
import '../datasource/cart_ds.dart';
import '../models/cart_response.dart' show CartResponse;

@Injectable(as:CartRepo  )
class CartRepoImpl implements CartRepo {
  CartDs cartDs;

  CartRepoImpl(this.cartDs);

  @override
  Future<bool> addToCart(String productId) {
    try {
      return cartDs.addToCart(productId);
    } catch (e) {
      throw GeneralException();
    }
  }

  @override
  Future<CartResponse> getCartDetails() {
    try {
      return cartDs.getCartDetails();
    } catch (e) {
      throw GeneralException();
    }
  }
}