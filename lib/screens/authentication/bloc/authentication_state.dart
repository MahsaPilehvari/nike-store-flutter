part of 'authentication_bloc.dart';

sealed class AuthenticationState extends Equatable {
  final bool isLogIn;
  const AuthenticationState(this.isLogIn);

  @override
  List<Object> get props => [isLogIn];
}

class AuthenticationInitial extends AuthenticationState {
  const AuthenticationInitial(super.isSignIn);
}

class AuthenticationSuccess extends AuthenticationState {
  const AuthenticationSuccess(super.isSignIn);
}

class AuthenticationLoading extends AuthenticationState {
  const AuthenticationLoading(super.isSignIn);
}

final class AuthenticationError extends AuthenticationState {
  final String message;
  const AuthenticationError(super.isSignIn, this.message);
  @override
  List<Object> get props => [isLogIn, message];
}
