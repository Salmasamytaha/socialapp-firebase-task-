import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

abstract class DetailsState extends Equatable {
  const DetailsState();
  @override
  List<Object?> get props => [];
}
class DetailsLoading extends DetailsState{}
class DetailsLoaded extends DetailsState{
  final List<QueryDocumentSnapshot> comments;
 const DetailsLoaded(this.comments);
 @override
  List<Object?> get props => [comments];
}
class DetailsError extends DetailsState{
  final String message;
const  DetailsError(this.message);
@override
List<Object?> get props => [message];
}