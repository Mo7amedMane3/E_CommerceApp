import 'package:injectable/injectable.dart' show injectable;

import '../../data/models/wish_response.dart' show WishResponse;
import '../repo/wish_repo.dart' show WishRepo;

@injectable
class AddProductToWishListUseCase {
  WishRepo repo;

  AddProductToWishListUseCase(this.repo);

  Future<bool> call(String prodId) => repo.addProductToWishList(prodId);
}