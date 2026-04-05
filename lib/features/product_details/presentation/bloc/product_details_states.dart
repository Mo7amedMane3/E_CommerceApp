import '../../../../core/Api/error_handling.dart';
import '../../../auth/presentation/bloc/auth_state.dart';

class ProductDetailsState {
  RequestStatus? getProductsDetailsStatus;
  bool? isAdded;
  BaseException? exception;

  ProductDetailsState({
    this.getProductsDetailsStatus = RequestStatus.initial,
    this.isAdded,
    this.exception,
  });

  ProductDetailsState copyWith({
    RequestStatus? getProductsDetailsStatus,
    bool? isAdded,
    BaseException? exception,
  }) {
    return ProductDetailsState(
      getProductsDetailsStatus:
      getProductsDetailsStatus ?? this.getProductsDetailsStatus,
      isAdded: isAdded ?? this.isAdded,
      exception: exception ?? this.exception,
    );
  }
}