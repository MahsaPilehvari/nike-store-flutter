import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nike_store/data/repository/auth_repository.dart';
import 'package:nike_store/utilities/error_handler.dart';
part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final IAuthRepository _iAuthRepository;
  bool isLogIn = true;
  AuthenticationBloc(this._iAuthRepository)
    : super(AuthenticationInitial(true)) {
    on<AuthenticationEvent>((event, emit) async {
      try {
        if (event is LoadAuthScreen) {
          emit(AuthenticationInitial(isLogIn));
        } else if (event is AuthButtonIsClicked) {
          emit(AuthenticationLoading(isLogIn));

          if (isLogIn) {
            await _iAuthRepository.logIn(event.username, event.password);
            emit(AuthenticationSuccess(isLogIn));
          } else {
            await _iAuthRepository.signUp(event.username, event.password);
            emit(AuthenticationSuccess(isLogIn));
          }
        } else if (event is AuthTextIsClicked) {
          isLogIn = !isLogIn;
          emit(AuthenticationInitial(isLogIn));
        }
      } catch (e) {
        String errorMessage = ErrorHandler.extractMessage(e);
        emit(AuthenticationError(isLogIn, errorMessage));
      }
    });
  }
}
