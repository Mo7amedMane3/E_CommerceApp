

import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/main_layout/favourite/presentation/bloc/wish_state.dart' show WishState;
import 'package:equatable/equatable.dart' show Equatable;
import 'package:injectable/injectable.dart' show injectable;

import '../../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/usecase/add_product_to_wish_list.dart';
import '../../domain/usecase/get_wish_list_usecase.dart';

part 'wish_events.dart';

@injectable
class WishBloc extends Bloc<WishEvent, WishState> {
  AddProductToWishListUseCase addProductToWishListUseCase;

  GetWishListUseCase getWishListUseCase;

  WishBloc(this.addProductToWishListUseCase, this.getWishListUseCase)
      : super(WishState()) {

    on<WishEvent>((event, emit) async {
      if (event is AddProductToWishList) {
        emit(state.copyWith(addProductToWishListStatus: RequestStatus.loading));

        try {
          bool res = await addProductToWishListUseCase.call(event.prodId);

          emit(
            state.copyWith(
              addProductToWishListStatus: RequestStatus.success,
              isAdded: res,
            ),
          );
        } catch (e) {
          emit(
            state.copyWith(addProductToWishListStatus: RequestStatus.error),
          );
        }
      }
      if (event is GetWishList) {
        emit(state.copyWith(getWishList: RequestStatus.loading));

        try {
          var res = await getWishListUseCase.call();

          emit(
            state.copyWith(getWishList: RequestStatus.success, response: res),
          );
        } catch (e) {
          emit(state.copyWith(getWishList: RequestStatus.error));
        }
      }
    });
  }
}