import 'package:ecommerce_app/features/auth/domain/entity/signup_request.dart';
import 'package:injectable/injectable.dart';

import '../../data/model/auth_response.dart';
import '../repository/auth_repository.dart';

@injectable
class SignupUseCase{
  AuthRepository authRepository;
  SignupUseCase(this.authRepository);
  Future<AuthResponse>call(SignupUseCase request)=>
      authRepository.signUp(request as SignUpRequest);
}
