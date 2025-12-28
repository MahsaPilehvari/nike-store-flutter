part of 'authentication_bloc.dart';

sealed class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

class AuthButtonIsClicked extends AuthenticationEvent {
  final String username;
  final String password;

  const AuthButtonIsClicked({required this.username, required this.password});

  @override
  List<Object> get props => [username, password];
}

class AuthTextIsClicked extends AuthenticationEvent {
  @override
  List<Object> get props => [];
}

class LoadAuthScreen extends AuthenticationEvent {}
