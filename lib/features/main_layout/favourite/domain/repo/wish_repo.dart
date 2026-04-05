import '../../data/models/wish_response.dart' show WishResponse;

abstract class WishRepo {
  Future<bool> addProductToWishList(String prodId);

  Future<WishResponse> getWishList();
}