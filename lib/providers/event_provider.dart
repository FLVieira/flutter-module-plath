import 'package:flutter/foundation.dart';

import '../models/event_model.dart';
import '../services/api_service.dart';

enum LoadingState { idle, loading, success, error }

class EventsProvider with ChangeNotifier {
  List<Event> _events = [];
  Event? _selectedEvent;
  LoadingState _state = LoadingState.idle;
  LoadingState _stateDetails = LoadingState.idle;
  String _errorMessage = '';

  List<Event> get events => _events;
  Event? get selectedEvent => _selectedEvent;
  LoadingState get state => _state;
  LoadingState get stateDetails => _stateDetails;
  String get errorMessage => _errorMessage;

  bool get isLoading => _state == LoadingState.loading;
  bool get isLoadingDetalhes => _stateDetails == LoadingState.loading;
  bool get hasError => _state == LoadingState.error;
  bool get hasErrorDetails => _stateDetails == LoadingState.error;

  Future<void> loadEvents() async {
    _state = LoadingState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _events = await ApiService.searchEvents();
      _state = LoadingState.success;
    } catch (e) {
      _state = LoadingState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  Future<void> searchEventById(String id) async {
    _stateDetails = LoadingState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _selectedEvent = await ApiService.searchEventById(id);
      _stateDetails = LoadingState.success;
    } catch (e) {
      _stateDetails = LoadingState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  void clearSelectedEvent() {
    _selectedEvent = null;
    _stateDetails = LoadingState.idle;
    notifyListeners();
  }
}
