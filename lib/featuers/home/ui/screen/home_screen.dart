import 'package:flutter/material.dart';
import 'package:note_app/core/const/app_colors.dart';
import 'package:note_app/core/helper/hive_helper.dart';
import 'package:note_app/core/shared/widgets/custom_text.dart';
import 'package:note_app/featuers/home/data/note_model.dart';
import 'package:note_app/featuers/new_note/ui/screen/new_note_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HiveHelper<NoteModel> notesBox;
  List<NoteModel> notes = [];

  @override
  void initState() {
    super.initState();
    notesBox = HiveHelper<NoteModel>('notes');
    _loadNotes(); // Open box once and keep it open
  }

  Future<void> _loadNotes() async {
    await notesBox.openBox(); // Safe: opens only if not already open
    setState(() {
      notes = notesBox.box.values.toList()
        ..sort((a, b) => b.id.compareTo(a.id)); // Newest first
    });
  }

  Future<void> _toggleDone(NoteModel note) async {
    final updated = NoteModel(
      id: note.id,
      title: note.title,
      desc: note.desc,
      dateTime: note.dateTime,
      done: !note.done,
    );

    await notesBox.put(note.id.toString(), updated);
    _loadNotes(); // Refresh list
  }

  Future<void> _deleteNote(NoteModel note) async {
    await notesBox.delete(note.id.toString());
    _loadNotes();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Note deleted"),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _editNote(NoteModel note) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NewNoteScreen(note: note)),
    );
    if (result == true) _loadNotes();
  }

  Color _getCardColor(bool done, int index) {
    if (done) return Colors.green.shade700;
    final colors = [
      Colors.teal.shade800,
      Colors.indigo.shade800,
      Colors.deepPurple.shade800,
      Colors.blueGrey.shade900,
      Colors.brown.shade800,
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NewNoteScreen()),
          );
          if (result == true) _loadNotes();
        },
        backgroundColor: AppColors.primaryColor,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 36),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomText(
                'My Notes',
                size: 34,
                fontFamily: 'Otama',
                weight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: notes.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/rafiki.png',
                              height: 260,
                            ),
                            const SizedBox(height: 24),
                            const CustomText(
                              'Create your first note!',
                              size: 22,
                              color: Colors.black87,
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.78,
                            ),
                        itemCount: notes.length,
                        itemBuilder: (context, index) {
                          final note = notes[index];

                          return Dismissible(
                            key: ValueKey(note.id), // Unique key
                            direction: DismissDirection.endToStart,
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.red.shade600,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: const Icon(
                                Icons.delete,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                            onDismissed: (_) => _deleteNote(note),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(18),
                              onTap: () => _editNote(note),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: _getCardColor(note.done, index),
                                  borderRadius: BorderRadius.circular(18),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 10,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            CircleAvatar(
                                              radius: 13,
                                              backgroundColor: Colors.white24,
                                              child: Text(
                                                '${index + 1}',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 11,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 5,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: note.done
                                                    ? Colors.green.shade600
                                                    : Colors.red.shade600,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                note.done ? 'Done' : 'Pending',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 14),
                                        Text(
                                          note.title,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 8),
                                        Expanded(
                                          child: Text(
                                            note.desc,
                                            style: const TextStyle(
                                              color: Colors.white70,
                                              fontSize: 13.5,
                                              height: 1.4,
                                            ),
                                            maxLines: 5,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          note.dateTime,
                                          style: const TextStyle(
                                            color: Colors.white60,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Toggle Button
                                    Positioned(
                                      bottom: 8,
                                      right: 8,
                                      child: GestureDetector(
                                        onTap: () => _toggleDone(note),
                                        child: Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(
                                              0.25,
                                            ),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            note.done
                                                ? Icons.check_circle
                                                : Icons.radio_button_unchecked,
                                            color: note.done
                                                ? Colors.greenAccent
                                                : Colors.orangeAccent,
                                            size: 32,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // NEVER close the box here! Remove this override
  // @override
  // void dispose() {
  //   notesBox.close();  // This was causing "box closed" error!
  //   super.dispose();
  // }
}
