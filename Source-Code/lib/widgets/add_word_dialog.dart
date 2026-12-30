import 'package:material_ui/material_ui.dart';

import '../data/speakora_catalog.dart';
import '../models/word_item.dart';
import '../theme/speakora_theme.dart';

/// Modal dialog for adding a custom pronunciation word.
class AddWordDialog extends StatefulWidget {
  const AddWordDialog({super.key});

  @override
  State<AddWordDialog> createState() => _AddWordDialogState();
}

class _AddWordDialogState extends State<AddWordDialog> {
  final _wordController = TextEditingController();
  final _respellingController = TextEditingController();
  final _meaningController = TextEditingController();
  final _tipController = TextEditingController();

  String _categoryId = 'everyday';
  Difficulty _difficulty = Difficulty.intermediate;
  String? _error;

  @override
  void dispose() {
    _wordController.dispose();
    _respellingController.dispose();
    _meaningController.dispose();
    _tipController.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _wordController.text.trim();
    if (text.isEmpty) {
      setState(() => _error = 'Please enter a word or phrase.');
      return;
    }
    Navigator.of(context).pop(
      _CustomWordPayload(
        word: text,
        categoryId: _categoryId,
        difficulty: _difficulty,
        respelling: _respellingController.text,
        meaning: _meaningController.text,
        tip: _tipController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: SpeakoraTheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: const Text(
        'Add custom word',
        style: TextStyle(fontWeight: FontWeight.w800),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              key: const Key('custom-word-input'),
              controller: _wordController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Word (use hyphens for syllables)',
                hintText: 'e.g. Ser-en-dip-i-ty',
                errorText: _error,
              ),
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('custom-respelling-input'),
              controller: _respellingController,
              decoration: const InputDecoration(
                labelText: 'Phonetic hint (optional)',
                hintText: 'e.g. sair-en-DIP-ih-tee',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _meaningController,
              decoration: const InputDecoration(
                labelText: 'Meaning (optional)',
                hintText: 'Short definition',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _tipController,
              decoration: const InputDecoration(
                labelText: 'Coaching tip (optional)',
                hintText: 'Which syllable to stress',
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Category',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: SpeakoraTheme.inkMuted,
              ),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              initialValue: _categoryId,
              items: kSpeakoraCategories
                  .map(
                    (c) => DropdownMenuItem(
                      value: c.id,
                      child: Text(c.name),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _categoryId = value);
              },
            ),
            const SizedBox(height: 14),
            const Text(
              'Difficulty',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: SpeakoraTheme.inkMuted,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: Difficulty.values.map((d) {
                final selected = _difficulty == d;
                return ChoiceChip(
                  label: Text(d.label),
                  selected: selected,
                  onSelected: (_) => setState(() => _difficulty = d),
                  selectedColor: d.softColor,
                  labelStyle: TextStyle(
                    color: selected ? d.color : SpeakoraTheme.inkMuted,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          key: const Key('save-custom-word'),
          onPressed: _submit,
          child: const Text('Add word'),
        ),
      ],
    );
  }
}

class _CustomWordPayload {
  const _CustomWordPayload({
    required this.word,
    required this.categoryId,
    required this.difficulty,
    required this.respelling,
    required this.meaning,
    required this.tip,
  });

  final String word;
  final String categoryId;
  final Difficulty difficulty;
  final String respelling;
  final String meaning;
  final String tip;
}

Future<WordItem?> showAddWordDialog(
  BuildContext context, {
  required WordItem Function({
    required String word,
    required String categoryId,
    required Difficulty difficulty,
    String respelling,
    String meaning,
    String tip,
  }) onAdd,
}) async {
  final payload = await showDialog<_CustomWordPayload>(
    context: context,
    builder: (_) => const AddWordDialog(),
  );
  if (payload == null) return null;
  return onAdd(
    word: payload.word,
    categoryId: payload.categoryId,
    difficulty: payload.difficulty,
    respelling: payload.respelling,
    meaning: payload.meaning,
    tip: payload.tip,
  );
}
