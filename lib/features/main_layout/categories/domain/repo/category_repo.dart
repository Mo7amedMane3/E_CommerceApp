import '../../data/models/sub_category_model.dart';

abstract class CategoryRepo {


  Future<SubCategoryModel> getSubCategory();
}