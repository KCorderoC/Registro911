import 'dart:io';
import 'package:flutter/material.dart';
//KaterinCordero Cubilete 2024-1575
import '../models/event.dart';

class DetailPage extends StatelessWidget {
  final Event event;

  const DetailPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        centerTitle: true,

        title: const Text(
          'Detalle del evento',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              event.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Text('Fecha: ${event.date}', style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 20),

            Text(event.description, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),

            event.image.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      File(event.image),
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                : const Text('No hay fotografía asociada.'),
          ],
        ),
      ),
    );
  }
}
