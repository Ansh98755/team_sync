part of 'comment_bloc.dart';
abstract class CommentEvent {}
class LoadComments extends CommentEvent { final String taskId; LoadComments(this.taskId); }
class AddComment extends CommentEvent { final Comment comment; AddComment(this.comment); }