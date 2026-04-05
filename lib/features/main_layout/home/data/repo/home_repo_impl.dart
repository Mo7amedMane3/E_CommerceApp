import 'package:ecommerce_app/core/Api/error_handling.dart';
import 'package:ecommerce_app/features/main_layout/home/data/datasourse/home_ds.dart';
import 'package:ecommerce_app/features/main_layout/home/data/models/category_model.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repo/home_repo.dart';
@Injectable(as:HomeRepo)
class HomeRepoImpl implements HomeRepo{
  HomeDataSource dataSource;
  HomeRepoImpl(this.dataSource);
  @override
  Future<CategoryModel> getCategories()async {
    try{
     var response = await  dataSource.getCategories();
     return response;

    }catch(e){
      throw GeneralException();
    }

  }

}
