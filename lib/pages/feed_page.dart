import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socialapp/Feed/feed_cubit.dart';
import 'package:socialapp/Feed/feed_state.dart';
import 'package:socialapp/pages/Details_page.dart';
import 'package:socialapp/services/service_firestore.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (_)=> FeedCubit(ServiceFirestore()),
        child: Scaffold(
          appBar: AppBar(title: Text("Feed"),),
          body: BlocBuilder<FeedCubit,FeedState>(
              builder: (context,state){
                if(state is FeedLoading){
                  return Center(child: CircularProgressIndicator(),);
                }else if(state is FeedLoaded){
                  return ListView.builder(
                      itemCount: state.posts.length,
                      itemBuilder: (context,index) {
                        final post = state.posts[index];
                        return ListTile(title: Text(post['title'] ?? 'Notitle'),
                          subtitle: Text(post['content'] ?? ''),
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (_) => DetailsPage(postId: post.id),),);
                          },
                        );
                      },
                  );
                }else if(state is FeedError){
                  return Center(child: Text('Error: ${state.message}'),);
                }
                return SizedBox();
              }),
        ),


    );
  }
}
