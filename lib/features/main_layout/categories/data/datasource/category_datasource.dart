
import '../models/sub_category_model.dart';

abstract class CategoryDs {
  Future<SubCategoryModel> getSubCategory();
}