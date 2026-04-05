import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../auth/presentation/bloc/auth_state.dart';
import '../../../home/domain/usecase/get_categors_usecase.dart';
import '../../domain/usecase/get_sub_category_usecase.dart';
import 'category_events.dart';
import 'category_state.dart';

@injectable
class CategoryBloc extends Bloc<CategoryEvents, CategoryState> {
  GetCategoriesUseCase getCategoriesUseCase;
  GetSubCategoryUseCasse getSubCategoryUseCasse;

  CategoryBloc(this.getCategoriesUseCase, this.getSubCategoryUseCasse)
      : super(CategoryState()) {
    on<GetCategoriesEvents>(_getCategories);
    on<ChangeSelectedIndex>(_changeSelectedIndex);
    on<GetSubCategoriesEvent>(_getSubCategories);
  }

  _changeSelectedIndex(ChangeSelectedIndex event, Emitter<CategoryState> emit) {
    emit(state.copyWith(selectedIndex: event.index));
  }

  _getSubCategories(
      GetSubCategoriesEvent event,
      Emitter<CategoryState> emit,
      ) async {
    emit(state.copyWith(getSubCategoriesStatus: RequestStatus.loading));

    try {
      var response = await getSubCategoryUseCasse();
      emit(
        state.copyWith(
          getSubCategoriesStatus: RequestStatus.success,
          subCategoryModel: response,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          getSubCategoriesStatus: RequestStatus.error,
          getSubCategoriesErrorMessage: e.toString(),
        ),
      );
    }
  }

  _getCategories(GetCategoriesEvents event, Emitter<CategoryState> emit) async {
    emit(state.copyWith(getCategoriesStatus: RequestStatus.loading));

    try {
      var response = await getCategoriesUseCase();
      emit(
        state.copyWith(
          getCategoriesStatus: RequestStatus.success,
          categoryModel: response,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          getCategoriesStatus: RequestStatus.error,
          getCategoriesErrorMessage: e.toString(),
        ),
      );
    }
  }
}