import 'package:flutter/widgets.dart';

/// Ngôn ngữ đang dùng ('vi' | 'en'). Thay đổi sẽ rebuild toàn app qua listener
/// ở [TiemVuiApp].
final ValueNotifier<String> appLanguage = ValueNotifier<String>('vi');

bool get isEnglish => appLanguage.value == 'en';
