import 'package:injectable/injectable.dart';

import '../repo/cart_repo.dart';

@injectable
class AddToCartUseCase {
  CartRepo repo;

  AddToCartUseCase(this.repo);

  Future<bool> call(String productId) => repo.addToCart(productId);
}