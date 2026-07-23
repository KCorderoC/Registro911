import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/event.dart';
import '../widgets/event_cart.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  List<Event> events = [];

  @override
  void initState() {
    super.initState();

    loadEvents();
  }

  Future<void> loadEvents() async {
    final data = await DatabaseHelper.getEvents();

    setState(() {
      events = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        centerTitle: true,

        title: const Text(
          'Eventos registrados',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: events.isEmpty
          ? const Center(child: Text('No hay eventos registrados.'))
          : ListView.builder(
              itemCount: events.length,

              itemBuilder: (context, index) {
                final event = events[index];

                return EventCard(event: event);
              },
            ),
    );
  }
}
