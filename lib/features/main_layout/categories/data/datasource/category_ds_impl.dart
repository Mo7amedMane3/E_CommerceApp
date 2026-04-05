import 'package:injectable/injectable.dart';

import '../../../../../core/Api/api_manger.dart';
import '../../../../../core/Api/endpoints..dart';
import '../models/sub_category_model.dart';
import 'category_datasource.dart' show CategoryDs;

@Injectable(as: CategoryDs)
class CategoryDsImpl implements CategoryDs {
  ApiManager apiManager;

  CategoryDsImpl(this.apiManager);

  @override
  Future<SubCategoryModel> getSubCategory() async {
    try {
      var response = await apiManager.get(Endpoints.subcategories);
      return SubCategoryModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}