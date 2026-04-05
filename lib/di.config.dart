// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import 'core/Api/api_manger.dart' as _i52;
import 'core/caching/cache_helper.dart' as _i164;
import 'features/auth/data/datasource/auth_data_source.dart' as _i987;
import 'features/auth/data/datasource/auth_ds_data_source_impl.dart' as _i387;
import 'features/auth/data/repository/auth_repo_impl.dart' as _i674;
import 'features/auth/domain/repository/auth_repository.dart' as _i279;
import 'features/auth/domain/usecase/login_usecase.dart' as _i770;
import 'features/auth/domain/usecase/signup_usecase.dart' as _i120;
import 'features/auth/presentation/bloc/auth_bloc.dart' as _i363;
import 'features/cart/data/datasource/cart_ds.dart' as _i284;
import 'features/cart/data/repo/cart_repo_impl.dart' as _i858;
import 'features/cart/domain/repo/cart_repo.dart' as _i411;
import 'features/cart/domain/usecase/add_to_cart.dart' as _i757;
import 'features/cart/domain/usecase/get_cart_details.dart' as _i179;
import 'features/cart/presentation/bloc/cart_bloc.dart' as _i239;
import 'features/main_layout/categories/data/datasource/category_datasource.dart'
    as _i80;
import 'features/main_layout/categories/data/datasource/category_ds_impl.dart'
    as _i459;
import 'features/main_layout/categories/data/repo/category_repo_impl.dart'
    as _i564;
import 'features/main_layout/categories/domain/repo/category_repo.dart'
    as _i159;
import 'features/main_layout/categories/domain/usecase/get_sub_category_usecase.dart'
    as _i963;
import 'features/main_layout/categories/presentation/bloc/category_bloc.dart'
    as _i916;
import 'features/main_layout/favourite/data/datasource/wish_ds.dart' as _i706;
import 'features/main_layout/favourite/data/repo/wish_repo_impl.dart' as _i728;
import 'features/main_layout/favourite/domain/repo/wish_repo.dart' as _i777;
import 'features/main_layout/favourite/domain/usecase/add_product_to_wish_list.dart'
    as _i630;
import 'features/main_layout/favourite/domain/usecase/get_wish_list_usecase.dart'
    as _i718;
import 'features/main_layout/favourite/presentation/bloc/wish_bloc.dart'
    as _i486;
import 'features/main_layout/home/data/datasourse/home_ds.dart' as _i428;
import 'features/main_layout/home/data/datasourse/home_ds_impl.dart' as _i1064;
import 'features/main_layout/home/data/repo/home_repo_impl.dart' as _i573;
import 'features/main_layout/home/domain/repo/home_repo.dart' as _i347;
import 'features/main_layout/home/domain/usecase/get_categors_usecase.dart'
    as _i291;
import 'features/main_layout/home/presentation/bloc/home_bloc.dart' as _i123;
import 'features/product_details/presentation/bloc/product_details_bloc.dart'
    as _i466;
import 'features/products_screen/data/datasource/product_ds.dart' as _i188;
import 'features/products_screen/data/repo/product_repo_impl.dart' as _i845;
import 'features/products_screen/domain/repo/product_repo.dart' as _i1030;
import 'features/products_screen/domain/usecase/get_product_usecase.dart'
    as _i88;
import 'features/products_screen/presentation/Bloc/product_bloc.dart' as _i696;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final sharedPreferencesModule = _$SharedPreferencesModule();
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => sharedPreferencesModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i52.ApiManager>(() => _i52.ApiManager());
    gh.factory<_i188.ProductDs>(
      () => _i188.ProductDSImpl(gh<_i52.ApiManager>()),
    );
    gh.factory<_i80.CategoryDs>(
      () => _i459.CategoryDsImpl(gh<_i52.ApiManager>()),
    );
    gh.factory<_i1030.ProductRepo>(
      () => _i845.ProductRepoImpl(gh<_i188.ProductDs>()),
    );
    gh.factory<_i428.HomeDataSource>(
      () => _i1064.HomeDataSourceImpl(gh<_i52.ApiManager>()),
    );
    gh.factory<_i88.GetProductsUseCase>(
      () => _i88.GetProductsUseCase(gh<_i1030.ProductRepo>()),
    );
    gh.lazySingleton<_i164.CacheHelper>(
      () => _i164.CacheHelper(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i159.CategoryRepo>(
      () => _i564.CategoryRepoImpl(gh<_i80.CategoryDs>()),
    );
    gh.factory<_i963.GetSubCategoryUseCasse>(
      () => _i963.GetSubCategoryUseCasse(gh<_i159.CategoryRepo>()),
    );
    gh.factory<_i987.AuthDataSource>(
      () => _i387.AuthDataSourceImpl(
        gh<_i52.ApiManager>(),
        gh<_i164.CacheHelper>(),
      ),
    );
    gh.factory<_i706.WishDs>(
      () => _i706.WishDsImpl(gh<_i52.ApiManager>(), gh<_i164.CacheHelper>()),
    );
    gh.factory<_i284.CartDs>(
      () => _i284.CartDsImpl(gh<_i52.ApiManager>(), gh<_i164.CacheHelper>()),
    );
    gh.factory<_i347.HomeRepo>(
      () => _i573.HomeRepoImpl(gh<_i428.HomeDataSource>()),
    );
    gh.factory<_i696.ProductBloc>(
      () => _i696.ProductBloc(gh<_i88.GetProductsUseCase>()),
    );
    gh.factory<_i777.WishRepo>(() => _i728.WishRepoImpl(gh<_i706.WishDs>()));
    gh.factory<_i291.GetCategoriesUseCase>(
      () => _i291.GetCategoriesUseCase(gh<_i347.HomeRepo>()),
    );
    gh.factory<_i279.AuthRepository>(
      () => _i674.AuthRepoImpl(
        gh<_i987.AuthDataSource>(),
        gh<_i164.CacheHelper>(),
      ),
    );
    gh.factory<_i411.CartRepo>(() => _i858.CartRepoImpl(gh<_i284.CartDs>()));
    gh.factory<_i770.LogiUseCase>(
      () => _i770.LogiUseCase(gh<_i279.AuthRepository>()),
    );
    gh.factory<_i120.SignupUseCase>(
      () => _i120.SignupUseCase(gh<_i279.AuthRepository>()),
    );
    gh.factory<_i916.CategoryBloc>(
      () => _i916.CategoryBloc(
        gh<_i291.GetCategoriesUseCase>(),
        gh<_i963.GetSubCategoryUseCasse>(),
      ),
    );
    gh.factory<_i757.AddToCartUseCase>(
      () => _i757.AddToCartUseCase(gh<_i411.CartRepo>()),
    );
    gh.factory<_i179.GetCartDetailsUseCase>(
      () => _i179.GetCartDetailsUseCase(gh<_i411.CartRepo>()),
    );
    gh.factory<_i630.AddProductToWishListUseCase>(
      () => _i630.AddProductToWishListUseCase(gh<_i777.WishRepo>()),
    );
    gh.factory<_i718.GetWishListUseCase>(
      () => _i718.GetWishListUseCase(gh<_i777.WishRepo>()),
    );
    gh.factory<_i486.WishBloc>(
      () => _i486.WishBloc(
        gh<_i630.AddProductToWishListUseCase>(),
        gh<_i718.GetWishListUseCase>(),
      ),
    );
    gh.factory<_i123.HomeBloc>(
      () => _i123.HomeBloc(
        gh<_i291.GetCategoriesUseCase>(),
        gh<_i179.GetCartDetailsUseCase>(),
      ),
    );
    gh.factory<_i239.CartBloc>(
      () => _i239.CartBloc(gh<_i179.GetCartDetailsUseCase>()),
    );
    gh.factory<_i466.ProductDetailsBloc>(
      () => _i466.ProductDetailsBloc(gh<_i757.AddToCartUseCase>()),
    );
    gh.factory<_i363.AuthBloc>(
      () => _i363.AuthBloc(gh<_i770.LogiUseCase>(), gh<_i120.SignupUseCase>()),
    );
    return this;
  }
}

class _$SharedPreferencesModule extends _i164.SharedPreferencesModule {}
