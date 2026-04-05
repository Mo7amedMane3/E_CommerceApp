import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/product_details/presentation/bloc/product_details_events.dart';
import 'package:ecommerce_app/features/product_details/presentation/bloc/product_details_states.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/Api/error_handling.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../cart/domain/usecase/add_to_cart.dart';

@injectable
class ProductDetailsBloc
    extends Bloc<ProductDetailsEvents, ProductDetailsState> {
  AddToCartUseCase addToCartUseCase;

  ProductDetailsBloc(this.addToCartUseCase) : super(ProductDetailsState()) {
    on<AddToCartEvent>(_addToCart);
  }

  _addToCart(AddToCartEvent event, Emitter<ProductDetailsState> emit) async {
    emit(state.copyWith(getProductsDetailsStatus: RequestStatus.loading));
    try {
      var result = await addToCartUseCase.call(event.productId);

      emit(
        state.copyWith(
          getProductsDetailsStatus: RequestStatus.success,
          isAdded: result,
        ),
      );
    } on BaseException catch (e) {
      emit(
        state.copyWith(
          getProductsDetailsStatus: RequestStatus.error,
          exception: e,
        ),
      );
    }
  }
}