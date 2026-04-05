import 'package:injectable/injectable.dart';

import '../../domain/repo/wish_repo.dart' show WishRepo;
import '../datasource/wish_ds.dart' show WishDs;
import '../models/wish_response.dart' show WishResponse;

@Injectable(as: WishRepo)
class WishRepoImpl implements WishRepo {
  WishDs wishDs;

  WishRepoImpl(this.wishDs);

  @override
  Future<bool> addProductToWishList(String prodId)async {
    return await wishDs.addProductToWishList(prodId);
  }

  @override
  Future<WishResponse> getWishList() {
    return wishDs.getWishList();
  }
}