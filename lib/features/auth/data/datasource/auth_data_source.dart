import 'package:ecommerce_app/features/auth/data/model/auth_response.dart';

import '../../domain/entity/signup_request.dart';

abstract class AuthDataSource{

  Future<AuthResponse>login(String email,String password);
  Future<AuthResponse>signUp(SignUpRequest request);

}


