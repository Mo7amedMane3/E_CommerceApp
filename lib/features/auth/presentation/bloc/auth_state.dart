import 'package:ecommerce_app/features/auth/data/model/auth_response.dart';

enum RequestStatus{
  initial,
  loading,
  success,
  error
}
class AuthState{
  RequestStatus ?loginRequestStatus;
  String ?loginErrorMassage;
  AuthResponse?loginResponse;

  RequestStatus ?signupRequestStatus;
  String ?signupErrorMassage;
  AuthResponse?signupResponse;
  AuthState({
    this.loginRequestStatus=RequestStatus.initial,
    this.loginErrorMassage,
    this.loginResponse,

    this.signupRequestStatus=RequestStatus.initial,
    this.signupErrorMassage,
    this.signupResponse,
  });
  AuthState copyWith({
    RequestStatus?loginRequestStatus,
    String? loginErrorMassage,
    AuthResponse? loginResponse,
    RequestStatus? signupRequestStatus,
    String? signupErrorMassage,
    AuthResponse? signupResponse,
  }){
    return AuthState(
      loginRequestStatus: loginRequestStatus??this.loginRequestStatus,
      loginErrorMassage: loginErrorMassage??this.loginErrorMassage,
      loginResponse: loginResponse??this.loginResponse,
      signupRequestStatus: signupRequestStatus??this.signupRequestStatus,
      signupErrorMassage: signupErrorMassage??this.signupErrorMassage,
      signupResponse: signupResponse??this.signupResponse,



    );
  }


}