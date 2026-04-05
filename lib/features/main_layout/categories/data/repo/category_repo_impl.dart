import 'package:injectable/injectable.dart';

import '../../../../../core/Api/error_handling.dart';
import '../../domain/repo/category_repo.dart';
import '../datasource/category_datasource.dart';
import '../models/sub_category_model.dart';

@Injectable(as: CategoryRepo)
class CategoryRepoImpl implements CategoryRepo {
  CategoryDs categoryDs;

  CategoryRepoImpl(this.categoryDs);

  @override
  Future<SubCategoryModel> getSubCategory() async {
    try {
      var response = await categoryDs.getSubCategory();
      return response;
    } catch (e) {
      throw ServerRouteException();
    }
  }
}