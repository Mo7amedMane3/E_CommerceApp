import '../../../../auth/presentation/bloc/auth_state.dart';
import '../../../../cart/data/models/cart_response.dart';
import '../../data/models/category_model.dart';

class HomeState {
  RequestStatus? getCategoriesRequestStatus;
  CartResponse? cartResponse;
  String? errorMessage;

  RequestStatus? getCartStatus;
  CategoryModel? model;
  String? cartErrorMessage;


  HomeState({
    this.getCategoriesRequestStatus,
    this.model,
    this.errorMessage,
    this.getCartStatus,
    this.cartResponse,
    this.cartErrorMessage,
  });

  HomeState copyWith({
    RequestStatus? getCategoriesRequestStatus,
    CategoryModel? model,
    String? errorMessage,
    RequestStatus? getCartStatus=RequestStatus.initial,
    CartResponse? cartResponse,
    String? cartErrorMessage,
  }) {
    return HomeState(
      getCategoriesRequestStatus:
      getCategoriesRequestStatus ?? this.getCategoriesRequestStatus,
      model: model ?? this.model,
      errorMessage: errorMessage ?? this.errorMessage,
      getCartStatus: getCartStatus ?? this.getCartStatus,
      cartResponse: cartResponse ?? this.cartResponse,
      cartErrorMessage: cartErrorMessage ?? this.cartErrorMessage,
    );
  }
}

