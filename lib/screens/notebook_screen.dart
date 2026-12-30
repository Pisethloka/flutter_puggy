import 'package:flutter/material.dart';
import 'package:notebook/models/note.dart';
import 'package:notebook/theme/app_colors.dart';
import 'package:notebook/theme/app_theme.dart';
import 'package:notebook/widgets/category_filter_bar.dart';
import 'package:notebook/widgets/coral_accent_pill.dart';
import 'package:notebook/widgets/coral_wave_header.dart';
import 'package:notebook/widgets/note_list_item.dart';

class NotebookScreen extends StatefulWidget {
  final VoidCallback onSearchTap;

  const NotebookScreen({super.key, required this.onSearchTap});

  @override
  State<NotebookScreen> createState() => _NotebookScreenState();
}

class _NotebookScreenState extends State<NotebookScreen> {
  /// Starter notes from our model, later we'll lift this into shared state
  final List<Note> _notes = createSeedNotes();
  NoteCategory? _selectedCategory; // null = "All"

  /// Notes filtered by whichever tab is active in CategoryFilterBar
  List<Note> get _filteredNotes {
    if (_selectedCategory == null) return _notes;
    return _notes.where((n) => n.category == _selectedCategory).toList();
  }

  /// Time-aware greeting matching the top of my home screen
  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning.';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening.';
  }

  @override
  Widget build(BuildContext context) {
    final notes = _filteredNotes;

    // Nested Scaffold lets the "New note" button appear only on this tab
    return Scaffold(
      floatingActionButton: _buildNewNoteButton(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CoralWaveHeader(height: 96),
          _buildHeader(notes.length),
          CategoryFilterBar(
            selectedCategory: _selectedCategory,
            onSelected: (category) {
              setState(() {
                _selectedCategory = category;
              });
            },
          ),
          const SizedBox(height: 4),
          const Divider(
            height: 1,
            thickness: 1,
            indent: 24,
            endIndent: 24,
            color: AppColors.border,
          ),
          //   Expanded gives ListView the remaining screen height so it can scroll
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 88),
              itemCount: notes.length,
              separatorBuilder: (_, __) => const Divider(
                height: 5,
                thickness: 1,
                color: AppColors.border,
              ),
              itemBuilder: (context, index) {
                final note = notes[index];
                return NoteListItem(
                  note: note,
                  showCategory: true,
                  onTap: () {
                    //   Next block: this will open NoteEditorScreen
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Opened: ${note.title}')),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Header for Notes
  Widget _buildHeader(int entryCount) {
    final label = entryCount == 1 ? '1 entry' : '$entryCount entries';

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_greeting, style: AppTheme.subtitle),
              const SizedBox(height: 8),
              Text('Your notebook.', style: AppTheme.h1),
              const SizedBox(height: 8),
              Row(
                children: [
                  const CoralAccentPill(width: 40),
                  const SizedBox(width: 8),
                  Text(label, style: AppTheme.subtitle),
                ],
              ),
            ],
          ),
          IconButton(
            onPressed: widget.onSearchTap,
            icon: const Icon(Icons.search, size: 29, color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  /// Crimson "New note" button anchored at bottom-right above the bottom nav.
  Widget _buildNewNoteButton() {
    return SizedBox(
      height: 44,
      child: ElevatedButton.icon(
        onPressed: () {
          /// TODO: Open blank NoteEditor Screen
        },
        icon: const Icon(Icons.edit_outlined, size: 16),
        label: Text('New note', style: AppTheme.buttonLinks),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.crimson,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
