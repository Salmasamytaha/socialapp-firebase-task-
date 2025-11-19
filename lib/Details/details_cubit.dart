import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socialapp/Details/details_state.dart';
import 'package:socialapp/services/service_firestore.dart';

class DetailsCubit extends Cubit<DetailsState> {
  final ServiceFirestore serviceFirestore;
  final String postId;
  DetailsCubit(this.serviceFirestore, this.postId):super(DetailsLoading()){
    loadComments();
  }
  void loadComments(){
    serviceFirestore.getCommentsStream(postId).listen((snapshot){
      emit(DetailsLoaded(snapshot.docs));
    },onError: (e){
      emit(DetailsError(e.toString()));
    });

  }
  Future<void>addComment(String commentText) async{
    await serviceFirestore.addComment(postId, commentText);
  }
}