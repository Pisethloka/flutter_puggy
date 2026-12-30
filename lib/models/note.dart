import 'package:flutter/material.dart';
/// Categories shown in the Home filter bar and on each note card.
/// Enhanced enums in Dart let us attach a display [label] to each value.
enum NoteCategory {
  personal('Personal', Icons.person_outline),
  journal('Journal', Icons.edit_note),
  studio('Studio', Icons.palette_outlined),
  reading('Reading', Icons.menu_book_outlined);

  final String label;
  final IconData icon;
  const NoteCategory(this.label, this.icon);
}

/// Immutable data model for a single notebook entry.
/// Keeping fields `final` prevents accidental mutations and makes state
/// updates predictable when we add editing and persistence later.
class Note {
  final String id;
  final String title;
  final String content;
  final NoteCategory category;
  final DateTime updatedAt;

  const Note({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.updatedAt,
  });

  /// Returns a modified copy of this note without mutating the original.
  /// Used whenever the user edits the title, content, or category.
  Note copyWith({
    String? title,
    String? content,
    NoteCategory? category,
    DateTime? updateAt,
  }) {
    return Note(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      updatedAt: updateAt ?? updatedAt,
    );
  }

  /// Live word count shown in the bottom-right of the Note Editor toolbar.
  int get wordCount {
    final trimmed = content.trim();
    if (trimmed.isEmpty) return 0;
    return trimmed.split(RegExp(r'\s+')).length;
  }

  /// matching the right side of each row on Home and Search.
  String get formattedDate {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final noteDay = DateTime(updatedAt.year, updatedAt.month, updatedAt.day);
    final diffDays = today.difference(noteDay).inDays;

    if (diffDays == 0) return 'Today';
    if (diffDays == 1) return 'Yesterday';

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${months[updatedAt.month - 1]} ${updatedAt.day}';
  }

  /// Single-line preview with newlines collapsed so list items stay neat.
  String get preview => content.replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// Starter notes taken directly from your Figcraft design so every screen
/// has realistic content right away.

List<Note> createSeedNotes() {
  final now = DateTime.now();
  return [
    Note(
      id: '1',
      title: 'Things i want to remember',
      content:
          'Call Mom on Sunday afternoon before dinner.\n\n'
          'Pick up the linen-bound A5 notebook from the stationary shop on 4th Street.\n\n'
          'Keep evenings screen-free after 9:00 PM when reading.',
      category: NoteCategory.personal,
      updatedAt: now,
    ),
    Note(
      id: '2',
      title: 'Weekend thoughts',
      content: 'Slow mornings without checking messages first make the rest of the day feel twice as long.',
      category: NoteCategory.journal,
      updatedAt: now.subtract(const Duration(days: 1)),
    ),
    Note(
      id: '3',
      title: 'Project ideas',
      content: 'A quiet reading list tracker with no steaks, just simple margins and yearly shelf view.',
      category: NoteCategory.studio,
      updatedAt: now.subtract(const Duration(days: 4)),
    ),
    Note(
      id: '4',
      title: 'Books to read',
      content: 'In praise of Shadows, The timeless way of building, and Four thousand weeks.',
      category: NoteCategory.reading,
      updatedAt: now.subtract(const Duration(days: 8)),
    ),
  ];
}
