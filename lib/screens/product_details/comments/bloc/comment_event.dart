part of 'comment_bloc.dart';

sealed class CommentEvent extends Equatable {
  const CommentEvent();

  @override
  List<Object> get props => [];
}

class LoadCommentList extends CommentEvent {}

class AddComment extends CommentEvent {
  final String title;
  final String content;

  const AddComment({required this.title, required this.content});
  @override
  List<Object> get props => [title, content];
}
