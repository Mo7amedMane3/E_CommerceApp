import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart' show injectable;

import '../../../auth/presentation/bloc/auth_state.dart' show RequestStatus;
import '../../domain/usecase/get_cart_details.dart' show GetCartDetailsUseCase;
import 'cart_state.dart' show CartState;
import 'catr_events.dart' show CartEvents, GetCartDetailsDataEvent;

@injectable
class CartBloc extends Bloc<CartEvents, CartState> {
  GetCartDetailsUseCase getCartDetailsUseCase;

  CartBloc(this.getCartDetailsUseCase) : super(CartState()) {
    on<GetCartDetailsDataEvent>(_getCartDetailsData);
  }

  _getCartDetailsData(
      GetCartDetailsDataEvent event,
      Emitter<CartState> emit,
      ) async {
    emit(state.copyWith(getCartDetailsStatus: RequestStatus.loading));
    try {
      var result = await getCartDetailsUseCase();
      emit(
        state.copyWith(
          getCartDetailsStatus: RequestStatus.success,
          cartResponse: result,
        ),
      );
    } catch (e) {
      emit(state.copyWith(getCartDetailsStatus: RequestStatus.error));
    }
  }
}