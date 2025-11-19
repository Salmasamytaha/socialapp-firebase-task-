import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socialapp/Feed/feed_state.dart';
import 'package:socialapp/services/service_firestore.dart';

class FeedCubit extends Cubit<FeedState> {
final   ServiceFirestore serviceFirestore;

  FeedCubit(this.serviceFirestore) :super(FeedLoading()){
    loadPosts();
  }
  void loadPosts(){
    serviceFirestore.getPostsStream().listen((snapshot){
      emit(FeedLoaded(snapshot.docs));
    },onError: (e){
    emit(FeedError(e.toString()));
    });

  }
}