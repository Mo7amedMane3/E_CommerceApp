 import 'package:ecommerce_app/core/Api/api_manger.dart';
import 'package:ecommerce_app/features/main_layout/home/data/models/category_model.dart';
import 'package:injectable/injectable.dart';

import 'home_ds.dart';
@Injectable(as:HomeDataSource)
class HomeDataSourceImpl implements HomeDataSource {
  ApiManager apiManager;

  HomeDataSourceImpl(this.apiManager);


  @override
  Future<CategoryModel> getCategories() async {
    try {
      var data = await apiManager.get("/categories");
      return CategoryModel.fromJson(data.data);
    } catch (e) {
      rethrow;
    }
  }
}