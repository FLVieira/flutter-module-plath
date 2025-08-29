import 'dart:async';

import '../models/event_model.dart';

class ApiService {
  static Future<List<Event>> searchEvents() async {
    await Future.delayed(Duration(seconds: 2));

    if (DateTime.now().millisecond % 10 == 0) {
      throw Exception('Erro ao carregar events');
    }

    final mockData = [
      {
        "id": "1",
        "name": "Conferência de Tecnologia 2025",
        "date": "2025-09-15",
        "type": "conferencia",
      },
      {
        "id": "2",
        "name": "Workshop Flutter Avançado",
        "date": "2025-10-20",
        "type": "workshop",
      },
      {
        "id": "3",
        "name": "Meetup Desenvolvedores Mobile",
        "date": "2025-09-30",
        "type": "meetup",
      },
      {
        "id": "4",
        "name": "Hackathon Inovação",
        "date": "2025-11-05",
        "type": "hackathon",
      },
      {
        "id": "5",
        "name": "Palestra UX/UI Design",
        "date": "2025-10-10",
        "type": "palestra",
      },
    ];

    return mockData.map((json) => Event.fromJson(json)).toList();
  }

  static Future<Event> searchEventById(String id) async {
    await Future.delayed(Duration(seconds: 1));

    final events = await searchEvents();
    final event = events.firstWhere(
      (e) => e.id == id,
      orElse: () => throw Exception('Event não encontrado'),
    );

    return event;
  }
}
