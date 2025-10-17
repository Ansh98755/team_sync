part of 'comment_bloc.dart';
abstract class CommentState extends Equatable { @override List<Object?> get props => []; }
class CommentInitial extends CommentState {}
class CommentLoadSuccess extends CommentState { final List<Comment> comments; CommentLoadSuccess(this.comments); @override List<Object?> get props => [comments]; }