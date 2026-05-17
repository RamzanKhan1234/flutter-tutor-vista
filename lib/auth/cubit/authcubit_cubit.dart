import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tutor_vista/auth/authrepository.dart';
import 'package:tutor_vista/auth/cubit/authcubit_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repo;

  AuthCubit(this.repo) : super(AuthState());

  Future<void> login(String email, String password) async {
    emit(
      state.copyWith(
        isLoadingLogin: true,
        errorLogin: null,
        isSuccessLogin: false,
      ),
    );

    try {
      final user = await repo.login(email, password);

      emit(
        state.copyWith(
          isLoadingLogin: false,
          loginModel: user,
          isSuccessLogin: true,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingLogin: false, errorLogin: e.toString()));
    }
  }

  //----------------------------SIGNUP--------------------------------

  void selectRole(int value) {
    final role = value == 1 ? 'student' : 'tutor';
    emit(state.copyWith(selectedRole: value, signUpRole: role));
  }

  Future<void> signup({
    required String email,
    required String phone,
    required String password,
  }) async {
    emit(
      state.copyWith(
        isLoadingSingUp: true,
        errorSignUp: null,
        isSuccessSignUp: false,
      ),
    );

    try {
      final response = await repo.signup(
        email: email,
        phone: phone,
        password: password,
        role: state.signUpRole ?? '',
      );

      emit(
        state.copyWith(
          isLoadingSingUp: false,
          isSuccessSignUp: true,
          errorSignUp: response.message.toString(),
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingSingUp: false, errorSignUp: e.toString()));
    }
  }
}
