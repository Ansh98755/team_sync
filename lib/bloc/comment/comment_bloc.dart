import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../models/comment.dart';
import '../../services/db_service.dart';

part 'comment_event.dart';
part 'comment_state.dart';
class CommentBloc extends Bloc<CommentEvent, CommentState> {
  final _uuid = Uuid();


  CommentBloc() : super(CommentInitial()) {
    on<LoadComments>((e, emit) async {
      final data = await DBService.getComments(e.taskId);
      emit(CommentLoadSuccess(data));
    });


    on<AddComment>((e, emit) async {
      await DBService.insertComment(e.comment);
      final data = await DBService.getComments(e.comment.taskId);
      emit(CommentLoadSuccess(data));
    });
  }
}