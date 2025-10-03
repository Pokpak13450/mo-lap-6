import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../models/note.dart';
import '../add_note_screen.dart';

class ItemNote extends StatelessWidget {
  final Note note;
  final Function(Note) onUpdate;

  const ItemNote({super.key, required this.note, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    final month = DateFormat.MMM().format(note.createdAt); // Sep
    final day = DateFormat.d().format(note.createdAt);     // 27
    final year = DateFormat.y().format(note.createdAt);    // 2025
    final time = DateFormat.jm().format(note.createdAt);   // 3:30 PM

    return GestureDetector(
      onTap: () async {
        // แตะเพื่อ "แก้ไข"
        final updatedNote = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddNoteScreen(editNote: note),
          ),
        );
        if (updatedNote != null) {
          onUpdate(updatedNote);
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // กล่องวันที่สีแดง
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    month,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    day,
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    year,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // เนื้อหาโน้ต
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    note.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            // เวลา
            Text(
              time,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
