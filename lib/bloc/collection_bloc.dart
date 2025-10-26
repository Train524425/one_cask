import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/collection_repository.dart';
import 'collection_event.dart';
import 'collection_state.dart';

class CollectionBloc extends Bloc<CollectionEvent, CollectionState> {
  final CollectionRepository repository;
  StreamSubscription? _connectivitySubscription;

  CollectionBloc({required this.repository}) : super(CollectionInitial()) {
    on<LoadCollectionEvent>(_onLoadCollection);
    on<RefreshCollectionEvent>(_onRefreshCollection);
    on<FilterCollectionEvent>(_onFilterCollection);

    // Listen to connectivity changes
    repository.connectivityStream.listen((isConnected) {
      if (isConnected && state is CollectionLoaded) {
        add(RefreshCollectionEvent());
      }
    });
  }

  Future<void> _onLoadCollection(
    LoadCollectionEvent event,
    Emitter<CollectionState> emit,
  ) async {
    emit(CollectionLoading());

    try {
      final isConnected = await repository.checkConnectivity();
      final items = await repository.getCollectionItems();

      emit(CollectionLoaded(items: items, isOffline: !isConnected));
    } catch (e) {
      emit(CollectionError(e.toString()));
    }
  }

  Future<void> _onRefreshCollection(
    RefreshCollectionEvent event,
    Emitter<CollectionState> emit,
  ) async {
    final currentState = state;

    try {
      final isConnected = await repository.checkConnectivity();

      if (isConnected) {
        final items = await repository.refreshCollectionItems();
        emit(CollectionLoaded(items: items, isOffline: false));
      } else if (currentState is CollectionLoaded) {
        // Keep current state but mark as offline
        emit(CollectionLoaded(items: currentState.items, isOffline: true));
      }
    } catch (e) {
      if (currentState is CollectionLoaded) {
        emit(CollectionLoaded(items: currentState.items, isOffline: true));
      } else {
        emit(CollectionError(e.toString()));
      }
    }
  }

  Future<void> _onFilterCollection(
    FilterCollectionEvent event,
    Emitter<CollectionState> emit,
  ) async {
    final currentState = state;

    if (currentState is CollectionLoaded) {
      if (event.query.isEmpty) {
        emit(
          CollectionLoaded(
            items: currentState.items,
            isOffline: currentState.isOffline,
          ),
        );
        return;
      }

      final filteredItems = currentState.items.where((item) {
        return item.name.toLowerCase().contains(event.query.toLowerCase()) ||
            item.year.contains(event.query) ||
            item.number.contains(event.query);
      }).toList();

      emit(
        CollectionLoaded(
          items: filteredItems,
          isOffline: currentState.isOffline,
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }
}
