
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../Details/details_cubit.dart';

class Addcommentwidget extends StatefulWidget{
  final String postId;
  const Addcommentwidget({required this.postId});

  @override
  State<Addcommentwidget> createState()=> _AddCommentWidgetState();

}
class _AddCommentWidgetState extends State<Addcommentwidget> {

  final TextEditingController _controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    final cubit =context.read<DetailsCubit>();
    return Padding(padding: EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(child: TextField(
            controller: _controller,
            decoration: InputDecoration(
                hintText: 'Add a Comment',
                border: OutlineInputBorder()
            ),
          ),
          ),
          IconButton( icon: Icon(Icons.send),onPressed: (){
            if(_controller.text.trim().isNotEmpty){
              cubit.addComment(_controller.text.trim());
              _controller.clear();
            }
          },)
        ],
      ),
    );
  }
}
