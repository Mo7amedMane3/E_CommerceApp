
import 'package:injectable/injectable.dart';

import '../../data/models/category_model.dart';
import '../repo/home_repo.dart';
@injectable
class GetCategoriesUseCase{
  HomeRepo repo;
  GetCategoriesUseCase(this.repo);
  Future<CategoryModel> call()async{
    return await repo.getCategories();
  }
}


