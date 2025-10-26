import 'package:equatable/equatable.dart';
import '../models/collection_item.dart';

abstract class CollectionState extends Equatable {
  const CollectionState();

  @override
  List<Object?> get props => [];
}

class CollectionInitial extends CollectionState {}

class CollectionLoading extends CollectionState {}

class CollectionLoaded extends CollectionState {
  final List<CollectionItem> items;
  final bool isOffline;

  const CollectionLoaded({required this.items, this.isOffline = false});

  @override
  List<Object?> get props => [items, isOffline];
}

class CollectionError extends CollectionState {
  final String message;

  const CollectionError(this.message);

  @override
  List<Object?> get props => [message];
}

