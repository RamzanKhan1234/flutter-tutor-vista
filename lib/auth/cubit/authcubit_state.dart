import 'package:tutor_vista/auth/model/loginm.dart';
import 'package:tutor_vista/auth/model/signupm.dart';

class AuthState {
  final bool isLoadingLogin;
  final String? errorLogin;
  final LoginModel? loginModel;
  final bool isSuccessLogin;
  //--------------------signup------------------------
  final int selectedRole;
  final String? signUpRole;
  final bool? isLoadingSingUp;
  final String? errorSignUp;
  final SignupResponseModel? signupResponseModel;
  final bool? isSuccessSignUp;

  AuthState({
    this.isLoadingLogin = false,
    this.errorLogin,
    this.loginModel,
    this.isSuccessLogin = false,
    //--------------------signup------------------------
    this.selectedRole = 0,
    this.signUpRole,
    this.isLoadingSingUp = false,
    this.errorSignUp,
    this.signupResponseModel,
    this.isSuccessSignUp = false,
  });

  AuthState copyWith({
    bool? isLoadingLogin,
    String? errorLogin,
    LoginModel? loginModel,
    bool? isSuccessLogin,
    //--------------------signup------------------------
    int? selectedRole,
    String? signUpRole,
    bool? isLoadingSingUp,
    String? errorSignUp,
    SignupResponseModel? signupResponseModel,
    bool? isSuccessSignUp,
  }) {
    return AuthState(
      isLoadingLogin: isLoadingLogin ?? this.isLoadingLogin,
      errorLogin: errorLogin ?? this.errorLogin,
      loginModel: loginModel ?? this.loginModel,
      isSuccessLogin: isSuccessLogin ?? this.isSuccessLogin,
      //--------------------signup------------------------
      selectedRole: selectedRole ?? this.selectedRole,
      signUpRole: signUpRole ?? this.signUpRole,
      isLoadingSingUp: isLoadingSingUp ?? this.isLoadingSingUp,
      errorSignUp: errorSignUp ?? this.errorSignUp,
      signupResponseModel: signupResponseModel ?? this.signupResponseModel,
      isSuccessSignUp: isSuccessSignUp ?? this.isSuccessSignUp,
    );
  }
}
