import 'package:flutter_test/flutter_test.dart';
import 'package:vui/services/data_loader.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('data EN load du 40 mon + 315 cau, cau truc khop VI', () async {
    final vi = await DataLoader.load(lang: 'vi');
    final en = await DataLoader.load(lang: 'en');

    expect(vi.items.length, 40);
    expect(en.items.length, 40);
    expect(vi.puzzles.length, 315);
    expect(en.puzzles.length, 315);

    // Cùng id, cùng tier, cùng đáp án — chỉ khác ngôn ngữ nội dung.
    expect(en.items.map((i) => i.id).toList(),
        vi.items.map((i) => i.id).toList());
    expect(en.puzzles.map((p) => p.id).toList(),
        vi.puzzles.map((p) => p.id).toList());
    expect(en.puzzles.map((p) => p.correctItemId).toList(),
        vi.puzzles.map((p) => p.correctItemId).toList());

    // Nội dung thực sự được dịch (khác bản VI).
    expect(en.items.first.name, isNot(vi.items.first.name));
    expect(en.puzzles.first.dialogue, isNot(vi.puzzles.first.dialogue));
  });
}
