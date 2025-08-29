class Event {
  final String id;
  final String name;
  final String date;
  final String type;

  Event({
    required this.id,
    required this.name,
    required this.date,
    required this.type,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      name: json['name'],
      date: json['date'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'date': date, 'type': type};
  }
}
