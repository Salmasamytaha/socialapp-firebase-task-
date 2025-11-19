import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socialapp/Details/details_cubit.dart';
import 'package:socialapp/Details/details_state.dart';
import 'package:socialapp/services/service_firestore.dart';
import 'package:socialapp/widget/addcommentwidget.dart';

class DetailsPage extends StatelessWidget {
final String postId;
  const DetailsPage({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (_)=>DetailsCubit(ServiceFirestore(), postId),
     child: Scaffold(
       appBar: AppBar(title: Text('Post Details'),),
       body: Column(
         children: [
           Expanded(
               child: BlocBuilder<DetailsCubit,DetailsState>
                 (builder:(context,state){
                   if(state is DetailsLoading){
                     return Center(child: CircularProgressIndicator(),);
                   }else if(state is DetailsLoaded){
                     return ListView.builder(
                         itemCount: state.comments.length,
                         itemBuilder: (context,index){
                           final comment= state.comments[index];
                           return ListTile(
                             title: Text(comment['text']??''),
                             subtitle: Text(comment['userId']?? ''),
                           );
                         },
                         );
                   }else if(state is DetailsError){
                     return Center(child: Text('Error: ${state.message}'),);
                   }
                   return SizedBox();
               },
               ),
           ),
           Addcommentwidget(postId:postId),
         ],
       ),
     ),

    );
  }
}