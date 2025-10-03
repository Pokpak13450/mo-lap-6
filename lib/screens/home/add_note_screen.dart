import 'package:flutter/material.dart';
import '../../models/note.dart';

class AddNoteScreen extends StatefulWidget {
  final Note? editNote; // ถ้ามี = โหมดแก้ไข

  const AddNoteScreen({super.key, this.editNote});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.editNote != null) {
      titleController.text = widget.editNote!.title;
      descController.text = widget.editNote!.description;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editNote == null ? "Add Note" : "Edit Note"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              if (titleController.text.isNotEmpty &&
                  descController.text.isNotEmpty) {
                Navigator.pop(
                  context,
                  Note(
                    title: titleController.text,
                    description: descController.text,
                    createdAt: widget.editNote?.createdAt ?? DateTime.now(),
                  ),
                );
              }
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: TextField(
                controller: descController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
