import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_note_app/models/note.dart';

void main() {
  test('Note model works correctly', () {
    final note = Note(
      id: 1,
      title: 'Judul Test',
      content: 'Isi Test',
      date: '2026-01-01',
    );

    final map = note.toMap();
    final result = Note.fromMap(map);

    expect(result.title, 'Judul Test');
    expect(result.content, 'Isi Test');
  });
}
