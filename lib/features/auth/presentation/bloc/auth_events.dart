import '../../domain/entity/signup_request.dart';

abstract class AuthEvents{}

class LoginEvent extends AuthEvents{
  String email;
  String password;
  LoginEvent(this.email,this.password);
}
class SignUpEvent extends AuthEvents{
  SignUpRequest request;
  SignUpEvent(this.request);
}
