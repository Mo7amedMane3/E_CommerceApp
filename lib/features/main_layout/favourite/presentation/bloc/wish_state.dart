import 'package:equatable/equatable.dart';

import '../../../../auth/presentation/bloc/auth_state.dart' show RequestStatus;
import '../../data/models/wish_response.dart' show WishResponse;

class WishState extends Equatable {
  RequestStatus? addProductToWishListStatus;
  bool? isAdded;
  RequestStatus? getWishList;
  WishResponse? response;

  WishState({
    this.addProductToWishListStatus = RequestStatus.initial,
    this.isAdded,
    this.getWishList,
    this.response,

  });

  WishState copyWith({
    RequestStatus? addProductToWishListStatus,
    bool? isAdded,
    RequestStatus? getWishList,
    WishResponse? response,
  }) {
    return WishState(
      addProductToWishListStatus:
      addProductToWishListStatus ?? this.addProductToWishListStatus,
      isAdded: isAdded ?? this.isAdded,
      getWishList: getWishList ?? this.getWishList,
      response: response ?? this.response,

    );
  }

  @override
  List<Object?> get props => [isAdded,response,getWishList,addProductToWishListStatus];
}