import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

abstract class FeedState  extends Equatable {
  const FeedState();

  @override
  List<Object?> get props => [];
}
class FeedLoading extends FeedState{}
class FeedLoaded extends FeedState{
  final List<QueryDocumentSnapshot> posts;
 const FeedLoaded(this.posts);
 @override
  List<Object?> get props =>[posts];
}
class FeedError extends FeedState{
  final String message;
 const FeedError(this.message);
  List<Object?> get props =>[message];
}
