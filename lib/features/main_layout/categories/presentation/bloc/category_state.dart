import '../../../../auth/presentation/bloc/auth_state.dart';
import '../../../home/data/models/category_model.dart';
import '../../data/models/sub_category_model.dart';

class CategoryState {
  RequestStatus? getCategoriesStatus;
  String? getCategoriesErrorMessage;
  CategoryModel? categoryModel;
  int selectedIndex;
  RequestStatus? getSubCategoriesStatus;
  String? getSubCategoriesErrorMessage;
  SubCategoryModel? subCategoryModel;

  CategoryState({
    this.getCategoriesStatus = RequestStatus.initial,
    this.getCategoriesErrorMessage,
    this.categoryModel,
    this.selectedIndex = 0,
    this.getSubCategoriesStatus = RequestStatus.initial,
    this.getSubCategoriesErrorMessage,
    this.subCategoryModel,
  });

  CategoryState copyWith({
    RequestStatus? getCategoriesStatus,
    String? getCategoriesErrorMessage,
    CategoryModel? categoryModel,
    int? selectedIndex,
    RequestStatus? getSubCategoriesStatus,
    String? getSubCategoriesErrorMessage,
    SubCategoryModel? subCategoryModel,
  }) {
    return CategoryState(
      getCategoriesStatus: getCategoriesStatus ?? this.getCategoriesStatus,
      getCategoriesErrorMessage:
      getCategoriesErrorMessage ?? this.getCategoriesErrorMessage,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      categoryModel: categoryModel ?? this.categoryModel,
      getSubCategoriesStatus:
      getSubCategoriesStatus ?? this.getSubCategoriesStatus,
      getSubCategoriesErrorMessage:
      getSubCategoriesErrorMessage ?? this.getSubCategoriesErrorMessage,

      subCategoryModel: subCategoryModel ?? this.subCategoryModel,
    );
  }
}