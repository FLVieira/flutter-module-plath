import 'package:flutter/material.dart';

import '../models/event_model.dart';

class CardEvent extends StatelessWidget {
  final Event event;
  final VoidCallback onTap;

  const CardEvent({super.key, required this.event, required this.onTap});

  Color _getColorByType(String type) {
    switch (type.toLowerCase()) {
      case 'conferencia':
        return Colors.blue;
      case 'workshop':
        return Colors.green;
      case 'meetup':
        return Colors.orange;
      case 'hackathon':
        return Colors.purple;
      case 'palestra':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(String data) {
    try {
      final date = DateTime.parse(data);
      return '${date.day}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (e) {
      return data;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cor = _getColorByType(event.type);

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      event.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: cor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      event.type.toUpperCase(),
                      style: TextStyle(
                        color: cor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                  SizedBox(width: 8),
                  Text(
                    _formatDate(event.date),
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
