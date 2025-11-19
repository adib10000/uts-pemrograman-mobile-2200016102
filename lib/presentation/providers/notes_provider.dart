import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/note.dart';
import '../../domain/repositories/notes_repository.dart';
import '../../injection/injection.dart';

class NotesState {
  final bool isLoading;
  final List<Note> notes;
  final String? error;

  NotesState({
    this.isLoading = false,
    this.notes = const [],
    this.error,
  });

  NotesState copyWith({
    bool? isLoading,
    List<Note>? notes,
    String? error,
  }) {
    return NotesState(
      isLoading: isLoading ?? this.isLoading,
      notes: notes ?? this.notes,
      error: error ?? this.error,
    );
  }
}

class NotesNotifier extends StateNotifier<NotesState> {
  final NotesRepository _notesRepository;

  NotesNotifier(this._notesRepository) : super(NotesState());

  Future<void> getNotes() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _notesRepository.getNotes();
    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: failure.message ?? 'Failed to load notes',
      ),
      (notes) => state = state.copyWith(
        isLoading: false,
        notes: notes,
      ),
    );
  }

  Future<void> addNote(Note note) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _notesRepository.addNote(note);
    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: failure.message ?? 'Failed to add note',
      ),
      (addedNote) => state = state.copyWith(
        isLoading: false,
        notes: [...state.notes, addedNote],
      ),
    );
  }

  Future<void> updateNote(Note note) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _notesRepository.updateNote(note);
    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: failure.message ?? 'Failed to update note',
      ),
      (updatedNote) => state = state.copyWith(
        isLoading: false,
        notes:
            state.notes.map((n) => n.id == note.id ? updatedNote : n).toList(),
      ),
    );
  }

  Future<void> deleteNote(String id) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _notesRepository.deleteNote(id);
    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: failure.message ?? 'Failed to delete note',
      ),
      (_) => state = state.copyWith(
        isLoading: false,
        notes: state.notes.where((note) => note.id != id).toList(),
      ),
    );
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  return getIt<NotesRepository>();
});

final notesProvider = StateNotifierProvider<NotesNotifier, NotesState>((ref) {
  final notesRepository = ref.watch(notesRepositoryProvider);
  return NotesNotifier(notesRepository);
});
