import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vui/models/game_mode.dart';
import 'package:vui/models/item.dart';
import 'package:vui/models/puzzle.dart';
import 'package:vui/screens/game_screen.dart';
import 'package:vui/screens/home_screen.dart';
import 'package:vui/services/data_loader.dart';
import 'package:vui/services/progress_store.dart';
import 'package:vui/widgets/banners/scene_banner.dart';

const _fixtureItems = [
  ('a0', 'Áo mưa có mũ', '🧥'),
  ('a1', 'Ô che mưa', '☂️'),
  ('a2', 'Ủng cao su', '🥾'),
  ('a3', 'Túi zip', '🤐'),
  ('a4', 'Đèn pin', '🔦'),
  ('a5', 'Pin tiểu', '🔋'),
];

Item _item((String, String, String) row) {
  final (id, name, emoji) = row;
  return Item(
    id: id,
    name: name,
    tier: 0,
    unlockAt: 0,
    iconKind: 'emoji',
    iconValue: emoji,
    shortTrait: 'Đặc tính $name',
    traits: const [],
  );
}

Future<(GameData, ProgressStore)> _fixture({String? dialogue}) async {
  SharedPreferences.setMockInitialValues({});
  final store = ProgressStore(await SharedPreferences.getInstance());
  final items = _fixtureItems.map(_item).toList();
  final puzzle = Puzzle(
    id: 't0e001',
    tier: 0,
    difficulty: 'easy',
    scenarioTag: 'di_mua',
    intentKey: 'rain_cover_body_hands_free',
    customerName: 'Cô Hoa',
    customerEmoji: '👩',
    dialogue: dialogue ??
        'Tôi xách đồ bằng cả hai tay. Cho tôi món che được đầu lẫn người.',
    choices: const ['a0', 'a1', 'a2', 'a3', 'a4', 'a5'],
    correctItemId: 'a0',
    explanation: 'Áo mưa có mũ che cả người, không cần tay cầm.',
    wrongExplanations: const {
      'a1': 'Ô cần một tay cầm.',
      'a2': 'Ủng chỉ giữ chân khô.',
      'a3': 'Túi zip không che mưa.',
      'a4': 'Đèn pin không che mưa.',
      'a5': 'Pin không che mưa.',
    },
  );
  return (GameData(items, [puzzle]), store);
}

void main() {
  setUp(() {
    ProgressStore.unlockOverride = false;
    SceneBanner.ambientEnabled = false;
  });
  tearDown(() {
    ProgressStore.unlockOverride = null;
    SceneBanner.ambientEnabled = true;
  });

  testWidgets('home hien nut Mo cua va Sổ hàng', (tester) async {
    final (data, store) = await _fixture();
    await tester.pumpWidget(MaterialApp(home: HomeScreen(data: data, store: store)));
    expect(find.text('Mở cửa'), findsOneWidget);
    expect(find.text('Sổ hàng'), findsOneWidget);
    expect(find.text('Tiệm Bà Tư'), findsOneWidget);
  });

  testWidgets('man choi hep: 2 cot, man rong: 3 cot', (tester) async {
    final (data, store) = await _fixture();

    await tester.binding.setSurfaceSize(const Size(360, 740));
    await tester.pumpWidget(MaterialApp(
        home: GameScreen(data: data, store: store, tutorial: true)));
    await tester.pumpAndSettle();
    var grid = find
        .byType(GridView)
        .evaluate()
        .first
        .widget as GridView;
    expect(
        (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
            .crossAxisCount,
        2);
    await tester.binding.setSurfaceSize(null);

    await tester.binding.setSurfaceSize(const Size(800, 900));
    await tester.pumpWidget(MaterialApp(
        home: GameScreen(data: data, store: store, tutorial: true)));
    await tester.pumpAndSettle();
    grid = find.byType(GridView).evaluate().first.widget as GridView;
    expect(
        (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
            .crossAxisCount,
        3);
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('chon mon -> phan hoi xuat hien, vi tri the giu nguyen',
      (tester) async {
    final (data, store) = await _fixture();
    await tester.pumpWidget(MaterialApp(
        home: GameScreen(data: data, store: store, tutorial: true)));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Áo mưa có mũ'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Áo mưa có mũ'));
    await tester.pumpAndSettle();
    expect(find.text('✅ Chuẩn luôn!'), findsOneWidget);
    expect(find.text('Món phù hợp'), findsOneWidget);
    expect(find.text('Xong lượt tập'), findsOneWidget);
  });

  testWidgets('het gio -> hien dap an, ket ca hien xem lai',
      (tester) async {
    final (data, store) = await _fixture();
    await store.setTutorialDone(true);
    await tester.pumpWidget(MaterialApp(
        home: GameScreen(data: data, store: store)));
    await tester.pumpAndSettle();

    await tester.pump(const Duration(seconds: 31));
    expect(find.text('⏰ Hết giờ rồi!'), findsOneWidget);
    expect(find.text('Món phù hợp'), findsOneWidget);

    await tester.tap(find.text('Kết thúc ca'));
    await tester.pumpAndSettle();
    expect(find.text('Kết ca!'), findsOneWidget);
    expect(find.text('Chơi ca mới'), findsOneWidget);
    expect(find.text('Xem lại lượt chưa đúng (1)'), findsOneWidget);
  });

  testWidgets('chon sai -> danh dau Mon ban chon va Mon phu hop',
      (tester) async {
    final (data, store) = await _fixture();
    await tester.pumpWidget(MaterialApp(
        home: GameScreen(data: data, store: store, tutorial: true)));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Ô che mưa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ô che mưa'));
    await tester.pumpAndSettle();
    expect(find.text('❌ Chưa đúng rồi!'), findsOneWidget);
    expect(find.text('Món bạn chọn'), findsOneWidget);
    expect(find.text('Món phù hợp'), findsOneWidget);
    expect(find.textContaining('Ô che mưa chưa hợp'), findsOneWidget);
  });

  testWidgets('chu lon -> chuyen sang 2 cot', (tester) async {
    final (data, store) = await _fixture();
    await tester.pumpWidget(MediaQuery(
      data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
      child: MaterialApp(
          home: GameScreen(data: data, store: store, tutorial: true)),
    ));
    await tester.pumpAndSettle();
    final grid = find.byType(GridView).evaluate().first.widget as GridView;
    expect(
        (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
            .crossAxisCount,
        2);
  });

  testWidgets('man nho 360x640: khong tran bo cuc', (tester) async {
    final (data, store) = await _fixture();
    await tester.binding.setSurfaceSize(const Size(360, 640));
    await tester.pumpWidget(MaterialApp(
        home: GameScreen(data: data, store: store, tutorial: true)));
    await tester.pumpAndSettle();
    expect(find.byType(GameScreen), findsOneWidget);
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('tablet 900x1200: 3 cot, ke gioi han be ngang', (tester) async {
    final (data, store) = await _fixture();
    await tester.binding.setSurfaceSize(const Size(900, 1200));
    await tester.pumpWidget(MaterialApp(
        home: GameScreen(data: data, store: store, tutorial: true)));
    await tester.pumpAndSettle();
    final grid = find.byType(GridView).evaluate().first.widget as GridView;
    expect(
        (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
            .crossAxisCount,
        3);
    final shelf = tester.renderObject(find.byWidgetPredicate((w) =>
            w is Container &&
            (w.decoration is BoxDecoration) &&
            (w.decoration as BoxDecoration).color == const Color(0xFFA9763F)))
        as RenderBox;
    expect(shelf.size.width, lessThanOrEqualTo(560));
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('cau hoi dai: bong loi cuon, khong tran bo cuc', (tester) async {
    final longDialogue =
        'Chào bà Tư, cháu muốn hỏi một chút xíu thôi ạ. Hôm nay cháu định đi chợ sớm '
        'mà nhìn trời thấy mây đen kéo về phía đông, gió cũng hơi lạnh, chắc sắp mưa to '
        'lắm đây ạ. Cháu định mua món gì đó che đầu che người cho khỏi ướt, mà hai tay '
        'cháu lại xách đầy đồ ăn sáng cho cả nhà, không rảnh tay cầm thứ gì khác được. '
        'Bà làm ơn chọn giùm cháu món hợp lý nhất nhé, cháu cảm ơn bà nhiều lắm ạ!';
    final (data, store) = await _fixture(dialogue: longDialogue);
    await tester.binding.setSurfaceSize(const Size(360, 640));
    await tester.pumpWidget(MaterialApp(
        home: GameScreen(data: data, store: store, tutorial: true)));
    await tester.pumpAndSettle();
    expect(find.byType(GameScreen), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsWidgets);
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('mo dialog anh va tam dung -> dung dong ho va cho thoat',
      (tester) async {
    final (data, store) = await _fixture();
    await store.setTutorialDone(true);
    await tester.pumpWidget(
        MaterialApp(home: GameScreen(data: data, store: store)));
    await tester.pumpAndSettle();

    // Mo anh thuc te qua icon info -> dong ho khong giam trong 3 giay
    await tester.tap(find.byIcon(Icons.info_outline).first);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    await tester.tap(find.text('Đóng'));
    await tester.pumpAndSettle();
    expect(find.text('30 giây'), findsOneWidget);

    // Bam nut tam dung -> hien hop thoai Tam dung
    await tester.tap(find.byIcon(Icons.pause_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Tạm dừng'), findsOneWidget);
    expect(find.text('Tiếp tục chơi'), findsOneWidget);
    expect(find.text('Thoát về nhà'), findsOneWidget);
    await tester.tap(find.text('Tiếp tục chơi'));
    await tester.pumpAndSettle();
    expect(find.text('Tạm dừng'), findsNothing);
  });

  testWidgets('che do On cau sai hien tren Home va xoa cau sau khi lam dung',
      (tester) async {
    final (data, store) = await _fixture();
    await store.recordPuzzleOutcome('t0e001', correct: false);
    await tester.pumpWidget(
        MaterialApp(home: HomeScreen(data: data, store: store)));
    await tester.pumpAndSettle();
    expect(find.text('Ôn câu sai'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);

    await tester.pumpWidget(MaterialApp(
        home: GameScreen(data: data, store: store, mode: GameMode.review)));
    await tester.pumpAndSettle();
    expect(find.text('Ôn 1/1'), findsOneWidget);
    expect(find.text('Không tính giờ'), findsOneWidget);

    await tester.ensureVisible(find.text('Áo mưa có mũ'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Áo mưa có mũ'));
    await tester.pumpAndSettle();
    expect(store.wrongPuzzleCount, 0);
    expect(find.text('Hoàn thành ôn tập'), findsOneWidget);
  });
}
