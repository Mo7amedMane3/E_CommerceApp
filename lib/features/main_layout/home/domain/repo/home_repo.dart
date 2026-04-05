import '../../data/models/category_model.dart';

abstract class HomeRepo{


  Future<CategoryModel> getCategories();

}