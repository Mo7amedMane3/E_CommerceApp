
import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/usecase/get_categors_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../../../auth/presentation/bloc/auth_state.dart';
import '../../../../cart/domain/usecase/get_cart_details.dart';
import 'home_event.dart';
import 'home_state.dart';
@injectable
class HomeBloc extends Bloc<HomeEvents,HomeState>{
  GetCartDetailsUseCase getCartUseCase;
  GetCategoriesUseCase getCategoriesUseCase;
  HomeBloc(this.getCategoriesUseCase,this.getCartUseCase):super(HomeState()){
    on<GetCategoriesEvent>(_getCategories);
    on<GetCartDetailsEvent>(_getCareDetails);

  }
  _getCareDetails(
      GetCartDetailsEvent event,
      Emitter<HomeState> emit)async{
    try {
      emit(state.copyWith(getCartStatus: RequestStatus.loading));
      var response =await getCartUseCase();
      emit(state.copyWith(getCartStatus: RequestStatus.success,
        cartResponse: response,
      ));

    }on Exception catch(e){
      emit(state.copyWith(getCartStatus: RequestStatus.error,cartErrorMessage: e.toString()));
    }   catch(e){
      emit(state.copyWith(getCartStatus: RequestStatus.error,
          cartErrorMessage: e.toString()));
    }
  }
  _getCategories(
      GetCategoriesEvent event,
      Emitter<HomeState> emit)async{
    try {
      emit(state.copyWith(getCategoriesRequestStatus: RequestStatus.loading));

       var response =await getCategoriesUseCase();
       emit(state.copyWith(getCategoriesRequestStatus: RequestStatus.success,
         model: response,
       ));




    }on Exception catch(e){
      emit(state.copyWith(getCategoriesRequestStatus: RequestStatus.error,errorMessage: e.toString()));

    }
    catch(e){
      emit(state.copyWith(getCategoriesRequestStatus: RequestStatus.error,errorMessage: e.toString()));

    }

  }


}