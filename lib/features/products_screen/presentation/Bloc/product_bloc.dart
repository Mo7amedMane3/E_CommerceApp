import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/products_screen/presentation/Bloc/product_event.dart';
import 'package:ecommerce_app/features/products_screen/presentation/Bloc/product_state.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/Api/error_handling.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/usecase/get_product_usecase.dart';

@injectable
class ProductBloc extends Bloc<ProductEvents, ProductState> {
  GetProductsUseCase getProductsUseCase;

  ProductBloc(this.getProductsUseCase) : super(ProductState()) {
    on<GetProductsEvent>(_getproducts);
  }

  _getproducts(GetProductsEvent event, Emitter<ProductState> emit) async {
    emit(state.copyWith(getProductsStatus: RequestStatus.loading));
    try {
      var result = await getProductsUseCase.call(event.catID);

      emit(
        state.copyWith(
          getProductsStatus: RequestStatus.success,
          productResponse: result,
        ),
      );
    } on BaseException catch (e) {
      emit(
        state.copyWith(getProductsStatus: RequestStatus.error, exception: e),
      );
    }
  }
}