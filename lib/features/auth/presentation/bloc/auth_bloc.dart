import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/auth/domain/usecase/login_usecase.dart';
import 'package:ecommerce_app/features/auth/domain/usecase/signup_usecase.dart';
import 'package:injectable/injectable.dart';

import 'auth_events.dart';
import 'auth_state.dart';
@injectable
class AuthBloc extends Bloc<AuthEvents, AuthState> {

  LogiUseCase loginUseCase;
  SignupUseCase signupUseCase;

  AuthBloc(this.loginUseCase, this.signupUseCase) : super(AuthState()) {
    on<LoginEvent>((event, emit) async {
      emit(state.copyWith(loginRequestStatus: RequestStatus.loading));

      try {
        var response = await loginUseCase.call(event.email, event.password);

        emit(
          state.copyWith(
            loginRequestStatus: RequestStatus.success,
            loginResponse: response,
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            loginRequestStatus: RequestStatus.error,
            loginErrorMassage: "Something went wrong",
          ),
        );
      }
    });
    on<SignUpEvent>((event, emit) async {
      emit(state.copyWith(signupRequestStatus: RequestStatus.loading));
      try {
        var response = await signupUseCase.call(event.request as SignupUseCase);

        emit(
          state.copyWith(
            signupRequestStatus: RequestStatus.success,
            signupResponse: response,
          ),
        );
      } on Exception catch (e) {
        emit(
          state.copyWith(
            signupRequestStatus: RequestStatus.error,
            signupErrorMassage: e.toString(),
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            signupRequestStatus: RequestStatus.error,
            signupErrorMassage: e.toString(),
          ),
        );
      }
    });
  }
}