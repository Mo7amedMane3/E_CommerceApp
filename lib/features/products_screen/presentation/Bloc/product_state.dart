import '../../../../core/Api/error_handling.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../data/models/product_response.dart';

class ProductState {
  RequestStatus? getProductsStatus;
  ProductResponse? productResponse;
  BaseException? exception;

  ProductState({
    this.getProductsStatus = RequestStatus.initial,
    this.productResponse,
    this.exception,
  });

  ProductState copyWith({
    RequestStatus? getProductsStatus,
    ProductResponse? productResponse,
    BaseException? exception,
  }) {
    return ProductState(
      getProductsStatus: getProductsStatus ?? this.getProductsStatus,
      productResponse: productResponse ?? this.productResponse,
      exception: exception ?? this.exception,
    );
  }
}