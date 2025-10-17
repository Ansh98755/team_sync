import 'package:flutter/material.dart';
import '../models/comment.dart';

class CommentTile extends StatelessWidget {
  final Comment comment;
  CommentTile({required this.comment});
  @override
  Widget build(BuildContext context) {
    return ListTile(title: Text(comment.text), subtitle: Text('${comment.authorId} • ${comment.createdAt}'));
  }
}