import '../../../main_layout/categories/data/models/sub_category_model.dart';
import '../../data/models/cart_response.dart';

abstract class CartRepo {
  Future<bool> addToCart(String productId);

  Future<CartResponse> getCartDetails();
}