import 'package:injectable/injectable.dart' show injectable;

import '../../data/models/wish_response.dart' show WishResponse;
import '../repo/wish_repo.dart' show WishRepo;

@injectable
class GetWishListUseCase {
  WishRepo repo;

  GetWishListUseCase(this.repo);

  Future<WishResponse> call() => repo.getWishList();
}