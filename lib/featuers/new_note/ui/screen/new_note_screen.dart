import 'package:flutter/material.dart';
import 'package:note_app/core/const/app_colors.dart';
import 'package:note_app/core/helper/hive_helper.dart';
import 'package:note_app/core/shared/widgets/cusomt_text_form_feild.dart';
import 'package:note_app/featuers/home/data/note_model.dart';

class NewNoteScreen extends StatefulWidget {
  final NoteModel? note;
  const NewNoteScreen({super.key, this.note});

  @override
  State<NewNoteScreen> createState() => _NewNoteScreenState();
}

class _NewNoteScreenState extends State<NewNoteScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late final HiveHelper<NoteModel> notesBox;

  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    notesBox = HiveHelper<NoteModel>('notes');
    notesBox.openBox();

    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _descController = TextEditingController(text: widget.note?.desc ?? '');

    _titleController.addListener(_checkChanges);
    _descController.addListener(_checkChanges);
  }

  void _checkChanges() {
    final newTitle = _titleController.text.trim();
    final newDesc = _descController.text.trim();
    final oldTitle = widget.note?.title.trim() ?? '';
    final oldDesc = widget.note?.desc.trim() ?? '';

    setState(() {
      _hasChanges = newTitle != oldTitle || newDesc != oldDesc;
    });
  }

  Future<void> _saveNote() async {
    final title = _titleController.text.trim();
    final desc = _descController.text.trim();

    if (title.isEmpty || desc.isEmpty) {
      _showEmptyWarning();
      return;
    }

    final note = NoteModel(
      id: widget.note?.id ?? DateTime.now().millisecondsSinceEpoch,
      title: title,
      desc: desc,
      dateTime: DateTime.now().toString(),
      done: widget.note?.done ?? false,
    );

    await notesBox.put(note.id.toString(), note);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(widget.note != null ? 'Note updated!' : 'Note created!'),
        backgroundColor: AppColors.primaryColor,
      ),
    );
    Navigator.pop(context, true);
  }

  Future<void> _deleteNote() async {
    if (widget.note == null) return;
    await notesBox.delete(widget.note!.id.toString());
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Note deleted!'),
        backgroundColor: Colors.red,
      ),
    );
    Navigator.pop(context, true);
  }

  void _showEmptyWarning() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              size: 60,
              color: Colors.orange,
            ),
            const SizedBox(height: 16),
            Text(
              'Empty Note',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
                fontFamily: 'Otama',
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Please add a title and description before saving.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Got it',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBackOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 20,
              offset: Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 24),
            const Icon(
              Icons.edit_note,
              size: 60,
              color: AppColors.primaryColor,
            ),
            const SizedBox(height: 16),
            Text(
              widget.note != null
                  ? 'You are editing a note'
                  : 'You have unsaved changes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Otama',
                color: AppColors.primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              'What would you like to do?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context); // Discard
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade200,
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Discard',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _saveNote();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Save',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            if (widget.note != null) ...[
              const SizedBox(height: 16),
              TextButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _showDeleteConfirm();
                },
                icon: const Icon(Icons.delete_forever, color: Colors.red),
                label: const Text(
                  'Delete Note',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirm() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Delete Note?',
          style: TextStyle(fontFamily: 'Otama', color: AppColors.primaryColor),
        ),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteNote();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (_hasChanges ||
                          _titleController.text.trim().isNotEmpty ||
                          _descController.text.trim().isNotEmpty) {
                        _showBackOptions();
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    child: Row(
                      children: const [
                        Icon(
                          Icons.arrow_back_ios_new,
                          color: AppColors.primaryColor,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Back',
                          style: TextStyle(
                            fontSize: 20,
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: _saveNote,
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      fixedSize: const Size(50, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    icon: const Icon(
                      Icons.check,
                      size: 28,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Title
              CustomTextFormField(
                controller: _titleController,
                hint: 'Title',
                fontFamily: 'Otama',
                textStyle: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primaryColor,
                  fontFamily: 'Otama',
                ),
                hintStyle: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey.shade400,
                  fontFamily: 'Otama',
                ),
                autofocus: widget.note == null,
              ),
              const SizedBox(height: 20),

              // Description
              CustomTextFormField(
                controller: _descController,
                hintText: 'Type something...',
                maxLines: 25,
                textStyle: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primaryColor,
                  fontFamily: 'Nunito',
                ),
                hintStyle: TextStyle(fontSize: 23, color: Colors.grey.shade400),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    // DO NOT close the box!
    super.dispose();
  }
}
