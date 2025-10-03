import 'package:flutter/material.dart';
import '../../models/note.dart';
import 'add_note_screen.dart';
import 'widgets/item_note.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Note> notes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5F8),
      appBar: AppBar(
        title: const Text("My Diary"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() {}),
          ),
        ],
      ),
      body: Center(
        child: notes.isEmpty
            ? const Text("Empty")
            : ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  return ItemNote(
                    note: notes[index],
                    onUpdate: (updatedNote) {
                      setState(() {
                        notes[index] = updatedNote; // อัปเดตโน้ตที่แก้ไข
                      });
                    },
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newNote = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNoteScreen()),
          );
          if (newNote != null) {
            setState(() {
              notes.add(newNote);
            });
          }
        },
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add),
      ),
    );
  }
}
