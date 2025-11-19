import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../presentation/providers/notes_provider.dart';

import '../../domain/entities/note.dart';
import '../../presentation/widgets/app_widgets.dart';

class NotesListScreen extends ConsumerStatefulWidget {
  const NotesListScreen({super.key});

  @override
  ConsumerState<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends ConsumerState<NotesListScreen> {
  final _searchController = TextEditingController();
  List<Note> _filteredNotes = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notesProvider.notifier).getNotes();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterNotes(String query, List<Note> notes) {
    if (query.isEmpty) {
      _filteredNotes = notes;
    } else {
      _filteredNotes = notes
          .where((note) =>
              note.title.toLowerCase().contains(query.toLowerCase()) ||
              note.content.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final notesState = ref.watch(notesProvider);

    if (_searchController.text.isEmpty) {
      _filteredNotes = notesState.notes;
    }

    return AppScaffold(
      title: 'Notes',
      actions: [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () => Navigator.pushNamed(context, '/settings'),
        ),
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
        ),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search notes...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor:
                    Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
              onChanged: (query) => _filterNotes(query, notesState.notes),
            ),
          ),
          Expanded(
            child: notesState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredNotes.isEmpty
                    ? const Center(child: Text('No notes found'))
                    : ListView.builder(
                        itemCount: _filteredNotes.length,
                        itemBuilder: (context, index) {
                          final note = _filteredNotes[index];
                          return Dismissible(
                            key: Key(note.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              color: Theme.of(context).colorScheme.error,
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              child: const Icon(Icons.delete_outline,
                                  color: Colors.white),
                            ),
                            onDismissed: (direction) async {
                              final removed = note;
                              final messenger = ScaffoldMessenger.of(context);
                              await ref
                                  .read(notesProvider.notifier)
                                  .deleteNote(note.id);
                              if (!mounted) return;
                              messenger.showSnackBar(
                                SnackBar(
                                  content: Text('${note.title} deleted'),
                                  action: SnackBarAction(
                                    label: 'Undo',
                                    onPressed: () async {
                                      await ref
                                          .read(notesProvider.notifier)
                                          .addNote(removed);
                                    },
                                  ),
                                ),
                              );
                            },
                            child: AppCard(
                              child: ListTile(
                                leading: CircleAvatar(
                                  child: Text(note.title.isNotEmpty
                                      ? note.title[0].toUpperCase()
                                      : '?'),
                                ),
                                title: Text(note.title),
                                subtitle: Text(
                                  note.content.length > 80
                                      ? '${note.content.substring(0, 80)}...'
                                      : note.content,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    '/note-form',
                                    arguments: note,
                                  );
                                },
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      tooltip: 'Edit',
                                      icon: const Icon(Icons.edit_outlined),
                                      onPressed: () {
                                        Navigator.pushNamed(
                                            context, '/note-form',
                                            arguments: note);
                                      },
                                    ),
                                    IconButton(
                                      tooltip: 'Share',
                                      icon: const Icon(Icons.share_outlined),
                                      onPressed: () {
                                        // Placeholder: integrate share plugin if desired
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  'Share not implemented')),
                                        );
                                      },
                                    ),
                                    PopupMenuButton<String>(
                                      onSelected: (value) async {
                                        if (value == 'delete') {
                                          final messenger =
                                              ScaffoldMessenger.of(context);
                                          final confirm =
                                              await showDialog<bool>(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              title: const Text('Delete note'),
                                              content: const Text(
                                                  'Are you sure you want to delete this note?'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.of(context)
                                                          .pop(false),
                                                  child: const Text('Cancel'),
                                                ),
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.of(context)
                                                          .pop(true),
                                                  child: const Text('Delete'),
                                                ),
                                              ],
                                            ),
                                          );
                                          if (confirm == true) {
                                            final removed = note;
                                            await ref
                                                .read(notesProvider.notifier)
                                                .deleteNote(note.id);
                                            if (!mounted) return;
                                            messenger.showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                    '${note.title} deleted'),
                                                action: SnackBarAction(
                                                  label: 'Undo',
                                                  onPressed: () async {
                                                    await ref
                                                        .read(notesProvider
                                                            .notifier)
                                                        .addNote(removed);
                                                  },
                                                ),
                                              ),
                                            );
                                          }
                                        }
                                      },
                                      itemBuilder: (context) => [
                                        const PopupMenuItem(
                                            value: 'delete',
                                            child: Text('Delete')),
                                      ],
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/note-form'),
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
    );
  }
}
