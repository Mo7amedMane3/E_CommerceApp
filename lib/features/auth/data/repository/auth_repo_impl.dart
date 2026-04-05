import 'package:ecommerce_app/core/Api/error_handling.dart';
import 'package:ecommerce_app/core/caching/cache_helper.dart';
import 'package:ecommerce_app/features/auth/data/datasource/auth_data_source.dart';
import 'package:ecommerce_app/features/auth/data/model/auth_response.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repository/auth_repository.dart';
@Injectable(as:AuthRepository)
class AuthRepoImpl implements AuthRepository{
  AuthDataSource authDataSource;
  CacheHelper cacheHelper;
  AuthRepoImpl(this.authDataSource,this.cacheHelper);

  @override
  Future<AuthResponse> login(String email, String password) async{
try{
  var response=await authDataSource.login(email, password);
   await cacheHelper.setString("token", response.token??"");
  return response;
}catch(e){

  throw Exception("UserName or Password is wrong");
}
  }

  @override
  Future<AuthResponse> signUp(request) async{
    try{
      var response=await authDataSource.signUp(request);

      return response;
    }catch(e){
      throw Exception("Something went wrong");
    }
  }
}