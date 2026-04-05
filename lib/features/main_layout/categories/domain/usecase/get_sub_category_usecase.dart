import 'package:injectable/injectable.dart';

import '../../data/models/sub_category_model.dart';
import '../repo/category_repo.dart';

@injectable
class GetSubCategoryUseCasse {
  CategoryRepo repo;

  GetSubCategoryUseCasse(this.repo);

  Future<SubCategoryModel> call() {
    return repo.getSubCategory();
  }
}