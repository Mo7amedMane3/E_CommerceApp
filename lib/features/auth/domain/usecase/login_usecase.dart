import 'package:ecommerce_app/features/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

import '../../data/model/auth_response.dart';
@injectable
class LogiUseCase{
  AuthRepository authRepository;
  LogiUseCase(this.authRepository);
  Future<AuthResponse>call(String email,String password)=>
      authRepository.login(email, password);
}

