import 'package:ecommerce_app/features/auth/data/model/auth_response.dart';

import '../entity/signup_request.dart';

abstract class AuthRepository{

  Future<AuthResponse>login(String email,String password);
  Future<AuthResponse>signUp(SignUpRequest request);

}