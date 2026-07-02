import 'package:flutter/material.dart';
import 'package:unittestapi/Demo/Model/User_Model.dart';


class PostCard extends StatelessWidget {

  final userapi post;

  const PostCard({

    super.key,

    required this.post,

  });

  @override
  Widget build(BuildContext context) {

    return Card(

      margin: const EdgeInsets.all(10),

      child: ListTile(

        leading: CircleAvatar(

          child: Text(post.id.toString()),

        ),

        title: Text(post.title ?? ''),

        subtitle: Text(post.body ?? ''),

      ),

    );

  }

}