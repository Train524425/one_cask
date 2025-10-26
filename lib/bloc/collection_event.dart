import 'package:equatable/equatable.dart';

abstract class CollectionEvent extends Equatable {
  const CollectionEvent();

  @override
  List<Object?> get props => [];
}

class LoadCollectionEvent extends CollectionEvent {
  const LoadCollectionEvent();
}

class RefreshCollectionEvent extends CollectionEvent {
  const RefreshCollectionEvent();
}

class FilterCollectionEvent extends CollectionEvent {
  final String query;

  const FilterCollectionEvent(this.query);

  @override
  List<Object?> get props => [query];
}

