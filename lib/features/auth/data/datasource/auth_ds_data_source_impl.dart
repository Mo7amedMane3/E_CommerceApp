import 'package:ecommerce_app/core/Api/api_manger.dart';
import 'package:ecommerce_app/features/auth/data/datasource/auth_data_source.dart';
import 'package:ecommerce_app/features/auth/data/model/auth_response.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/caching/cache_helper.dart';
@Injectable(as:AuthDataSource)
class AuthDataSourceImpl implements AuthDataSource{
  ApiManager apiManager;
  CacheHelper cacheHelper;

  AuthDataSourceImpl(this.apiManager,this.cacheHelper);
  @override
  Future<AuthResponse> login(String email, String password)async {
    try{
      var response= await apiManager.post("/auth/signin",data: {
        "email":email,
        "password":password
        });
      var result=  AuthResponse.fromJson(response.data);
     await cacheHelper.setString("token", result.token??"");
      return result;
    }catch(e){
      print(e);
      rethrow;
    }
  }

  @override
  Future<AuthResponse> signUp(request) async{
    try{
      var response= await apiManager.post("/auth/signup",
          data: request.toJson(),

      );
      return AuthResponse.fromJson(response.data);
    }catch(e){
      rethrow;
    }
  }
  }