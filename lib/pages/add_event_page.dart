import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../database/database_helper.dart';
import '../models/event.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final TextEditingController titleController = TextEditingController();

  final TextEditingController descriptionController = TextEditingController();

  DateTime selectedDate = DateTime.now();

  File? selectedImage;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Registrar evento',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Container(
        color: Colors.grey.shade100,

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const Text(
                'Formulario de registro',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 30),

              Text(
                'Fecha: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                style: const TextStyle(fontSize: 18),
              ),

              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Título del evento',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: descriptionController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Descripción',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: pickImage,

                  icon: const Icon(Icons.photo),

                  label: const Text('Seleccionar fotografía'),
                ),
              ),
              const SizedBox(height: 20),

              selectedImage != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        selectedImage!,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                  : const Text('No se ha seleccionado ninguna fotografía.'),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),

                  onPressed: () async {
                    if (titleController.text.trim().isEmpty ||
                        descriptionController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Complete todos los campos obligatorios.',
                          ),
                        ),
                      );

                      return;
                    }

                    Event event = Event(
                      title: titleController.text,

                      description: descriptionController.text,

                      date:
                          '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',

                      image: selectedImage?.path ?? '',
                    );

                    await DatabaseHelper.insertEvent(event);

                    Navigator.pop(context);
                  },

                  child: const Text('Guardar evento'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
