import 'package:injectable/injectable.dart';

import '../../data/models/cart_response.dart';
import '../repo/cart_repo.dart';

@injectable
class GetCartDetailsUseCase {
  CartRepo repo;

  GetCartDetailsUseCase(this.repo);

  Future<CartResponse> call() => repo.getCartDetails();
}