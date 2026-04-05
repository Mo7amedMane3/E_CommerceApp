import '../../../auth/presentation/bloc/auth_state.dart' show RequestStatus;
import '../../data/models/cart_response.dart' show CartResponse;

class CartState {
  RequestStatus? getCartDetailsStatus;
  CartResponse? cartResponse;
  String? getCartDetailsErrorMessage;

  CartState({
    this.getCartDetailsStatus,
    this.cartResponse,
    this.getCartDetailsErrorMessage,
  });

  CartState copyWith({
    RequestStatus? getCartDetailsStatus,
    CartResponse? cartResponse,
    String? getCartDetailsErrorMessage,
  }) {
    return CartState(
      getCartDetailsStatus: getCartDetailsStatus ?? this.getCartDetailsStatus,
      cartResponse: cartResponse ?? this.cartResponse,
      getCartDetailsErrorMessage:
      getCartDetailsErrorMessage ?? this.getCartDetailsErrorMessage,
    );
  }
}