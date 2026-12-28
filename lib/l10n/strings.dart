/// Bảng chuỗi giao diện. Lớp cơ sở giữ nguyên tiếng Việt (mặc định),
/// [StringsEn] ghi đè sang tiếng Anh.
class Strings {
  const Strings();

  String get appTitle => 'Tiệm Bà Tư';
  String get shopName => 'Tiệm Bà Tư';

  // Chung
  String get home => 'Về nhà';
  String get close => 'Đóng';
  String get cancel => 'Huỷ';
  String get retry => 'Thử lại';
  String get continueLabel => 'Tiếp tục';
  String get settings => 'Cài đặt';
  String get about => 'Giới thiệu ứng dụng';

  // Chế độ chơi
  String get modeShift => 'Ca thường';
  String get modeBlitz => 'Chơi nhanh 60s';
  String get modeEndless => 'Vô tận';
  String get modeReview => 'Ôn câu sai';

  // Home
  String get openShop => 'Mở cửa';
  String get otherModes => 'Chế độ khác';
  String get cornerTitle => 'Góc tiệm';
  String get statCoins => 'Xu';
  String get statRecord => 'Kỷ lục';
  String get statOpened => 'Đã mở';
  String get catalog => 'Sổ hàng';
  String get upgrade => 'Nâng cấp tiệm';
  String get achievements => 'Thành tích';
  String get openedOf => 'Đã mở';

  // Settings
  String get audioSection => 'Âm thanh & rung';
  String get musicLabel => 'Nhạc nền';
  String get musicSubtitle => 'Nhạc sáo diều êm dịu';
  String get sfxLabel => 'Hiệu ứng âm';
  String get sfxSubtitle => 'Tiếng đúng, sai và kết ca';
  String get hapticLabel => 'Rung phản hồi';
  String get hapticSubtitle => 'Rung nhẹ khi chọn món';
  String get infoSection => 'Thông tin';
  String get licenseLink => 'Giấy phép mã nguồn mở';
  String get privacyPolicy => 'Chính sách bảo mật';
  String get dataSection => 'Dữ liệu';
  String get languageLabel => 'Ngôn ngữ';
  String get languageVietnamese => 'Tiếng Việt';
  String get languageEnglish => 'English';
  String get resetProgress => 'Đặt lại tiến trình chơi';
  String get resetConfirmTitle => 'Đặt lại tiến trình?';
  String get resetConfirmBody =>
      'Toàn bộ xu, cấp mở khoá, huy hiệu, kỷ lục và câu sai sẽ bị xoá. '
      'Không thể hoàn tác. Bạn chắc chắn chứ?';
  String get resetAction => 'Đặt lại';
  String get resetDone => 'Đã đặt lại tiến trình.';
  String get versionFooter => 'Tiệm Bà Tư · Phiên bản 1.0';

  // Chơi
  String get pauseTitle => 'Tạm dừng';
  String get buyHint => 'Mua gợi ý (50 xu)';
  String get hintNotEnoughCoins => 'Không đủ xu để mua gợi ý!';

  // Kết ca / kết thúc
  String get shareResult => 'Chia sẻ kết quả';
  String get playAgain => 'Chơi lại';
  String get reviewContinue => 'Ôn tiếp';
  String get playNewShift => 'Chơi ca mới';
  String get reviewWrong => 'Xem lại lượt chưa đúng';
  String get score => 'Điểm';
  String get best => 'Kỷ lục';
  String get newRecord => '🏆 Kỷ lục mới!';

  // About
  String get aboutTitle => 'Giới thiệu';
  String get aboutHowTo => 'Cách chơi';
  String get aboutInShop => 'Trong tiệm có';
  String get aboutSources => 'Nguồn tư liệu';

  // Tutorial done
  String get firstShiftStart => 'Bắt đầu ca đầu tiên';

  // Catalog
  String get catalogTitle => 'Sổ hàng';
  String get itemPhoto => 'Ảnh';
  String get noPhoto => 'Chưa có ảnh thực tế';

  // Trong ca chơi
  String get tutorialRound => 'Lượt tập';
  String customerProgress(int a, int b) => 'Khách $a/$b';
  String correctCount(int n) => 'Đúng: $n';
  String reviewProgress(int a, int b) => 'Ôn $a/$b';
  String get pauseQuitTooltip => 'Tạm dừng / Thoát ca';
  String get noTimer => 'Không tính giờ';
  String scoreChip(int n) => 'Điểm: $n';
  String get audioTooltip => 'Cài đặt âm thanh & rung';
  String get pauseTrainingBody => 'Bạn muốn tiếp tục lượt tập hay quay về nhà?';
  String get pauseBody =>
      'Đồng hồ đang tạm dừng. Thoát lúc này sẽ không lưu kết quả ca hiện tại.';
  String get continuePlaying => 'Tiếp tục chơi';
  String get quitToHome => 'Thoát về nhà';
  String answerIs(String name) => 'Đáp án là $name.';
  String doesNotFit(String name) => '$name chưa hợp:';
  String get btnPracticeDone => 'Xong lượt tập';
  String get btnEndShift => 'Kết thúc ca';
  String get btnNextCustomer => 'Khách tiếp theo →';
  String get btnReviewDone => 'Hoàn thành ôn tập';
  String get btnNextQuestion => 'Câu tiếp theo →';
  String get btnContinueArrow => 'Tiếp tục →';
  String get feedbackCorrect => '✅ Chuẩn luôn!';
  String get feedbackTimedOut => '⏰ Hết giờ rồi!';
  String get feedbackWrong => '❌ Chưa đúng rồi!';

  // Thẻ món
  String get bestMatch => 'Món phù hợp';
  String get yourPick => 'Món bạn chọn';

  // Nâng cấp
  String get upgradeTitle => 'Nâng cấp tiệm';
  String get upShelfName => 'Kệ hàng';
  String get upSignName => 'Biển hiệu';
  String get upCounterName => 'Quầy thu ngân';
  String get upShelfDesc => 'Thêm 2 giây mỗi khách (mỗi cấp)';
  String get upSignDesc => 'Gắn sao danh dự lên biển hiệu';
  String get upCounterDesc => 'Thêm 10% xu mỗi ca (mỗi cấp)';
  String levelLine(int lvl, int max, int cost) => 'Cấp $lvl/$max · $cost xu';
  String get maxed => 'Đã tối đa';
  String get upgradeBtn => 'Nâng cấp';
  String get doneLabel => 'Xong';
  String yourCoins(int n) => 'Bạn có $n xu';
  String get upgradeSuccess => 'Nâng cấp thành công!';
  String get upgradeNoCoins => 'Không đủ xu rồi!';

  // Thành tích
  String badgesHeader(int a, int b) => 'Huy hiệu ($a/$b)';
  String claimAll(int n) => 'Nhận tất cả ($n)';
  String get questsHeader => 'Nhiệm vụ hoàn thành:';

  // Sổ hàng
  String unlockedCount(int a, int b) => 'Đã mở $a/$b món';
  String openAt(int n) => 'Mở ở $n lượt đúng';
  String get allOpened => 'Kho đã mở hết — quá giỏi!';
  String moreToOpen(int x, int y) => 'Còn $x lượt đúng nữa để mở $y món mới';

  // Kết thúc
  String get endBlitz => 'Hết 60 giây!';
  String get endEndless => 'Hết mạng rồi!';
  String get endReviewDone => 'Ôn tập xong!';
  String get endShift => 'Kết ca!';
  String servedCorrect(int a) => 'Phục vụ đúng $a khách';
  String servedCorrectRe(int a, int b) => 'Phục vụ đúng $a/$b khách';
  String reviewedCorrect(int a, int b) => 'Ôn đúng $a/$b câu';
  String answeredCorrect(int a) => 'Trả lời đúng $a câu';
  String get reviewAllDone => 'Tuyệt vời! Không còn câu nào cần ôn nữa.';
  String reviewRemaining(int n) => 'Còn $n câu cần ôn thêm.';
  String reviewWrongCount(int n) => 'Xem lại lượt chưa đúng ($n)';
  String shiftScore(int n) => 'Điểm ca: $n';
  String questsInline(String q) => '✔ Nhiệm vụ: $q';
  String get newItemsBadge => '🎁 Món vừa mở';

  // Thành tích
  String get questsToday => 'Nhiệm vụ hôm nay';
  String get claimedLabel => 'Đã nhận';
  String claimedBadge(int a, String l) => 'Đã nhận +$a xu từ huy hiệu "$l"!';
  String claimedAllTotal(int a) => 'Đã nhận tổng cộng +$a xu từ các huy hiệu mới!';

  // Tutorial xong
  String get tutorialDoneTitle => 'Tập xong rồi!';
  String get tutorialDoneBody =>
      'Giờ là ca thật: 5 khách mỗi ca, mỗi khách 30 giây. '
      'Trả lời đúng càng nhanh, điểm càng cao!';

  // Lời chào đầu ca
  String get greetingRole => 'Bà Tư — chủ tiệm';
  String get greetingLine => 'Nào nhóc, muốn mua gì nào?';
  String get greetingOk => 'Dạ, con vào tiệm!';

  // Huy hiệu
  String badgeLabel(String id) => switch (id) {
        'b_first' => 'Khách đầu tiên',
        'b_10' => 'Chục khách',
        'b_100' => 'Trăm khách',
        'b_all_items' => 'Chủ tiệm giỏi',
        'b_streak3' => 'Chuỗi 3 ngày',
        'b_high500' => 'Kỷ lục 500',
        'b_combo5' => 'Combo x5',
        'b_3stars' => 'Ca 3 sao',
        'b_vip' => 'Chiều khách VIP',
        'b_blitz' => 'Tay nhanh 60s',
        'b_endless' => 'Bền bỉ vô tận',
        'b_upgrade' => 'Tiệm khang trang',
        _ => id,
      };
  String badgeReq(String id) => switch (id) {
        'b_first' => 'Phục vụ đúng 1 khách',
        'b_10' => 'Phục vụ đúng 10 khách',
        'b_100' => 'Phục vụ đúng 100 khách',
        'b_all_items' => 'Mở đủ 40/40 món',
        'b_streak3' => 'Chơi 3 ngày liên tiếp',
        'b_high500' => 'Đạt 500 điểm trong Ca thường',
        'b_combo5' => 'Đạt chuỗi 5 câu đúng liên tiếp',
        'b_3stars' => 'Đạt 3 sao (5/5) trong Ca thường',
        'b_vip' => 'Phục vụ đúng 3 khách VIP',
        'b_blitz' => 'Đạt 500 điểm Chơi nhanh 60s',
        'b_endless' => 'Đúng 10 khách chế độ Vô tận',
        'b_upgrade' => 'Nâng cấp tổng cộng 6 cấp',
        _ => id,
      };

  // Nhiệm vụ ngày
  String get questServe10 => 'Phục vụ 10 khách';
  String get questScore400 => 'Một ca đạt 400 điểm';
  String get questStreak3 => 'Chuỗi 3 câu đúng liên tiếp';
  String get questNewItem => 'Mở món mới';

  // About body
  String get aboutShopSub => 'Trò chơi rèn cách chọn đồ đúng nhu cầu';
  String get aboutIntro =>
      'Bạn là chủ một tiệm tạp hóa nhỏ. Mỗi khách ghé qua kể một câu '
      'chuyện và cần đúng một món đồ phù hợp. Nghe kỹ, chọn đúng trên '
      'kệ — càng nhanh, điểm càng cao!';
  String get aboutB1 => 'Đọc lời kể của khách và chọn đúng 1 món phù hợp trên kệ.';
  String get aboutB2 =>
      'Bấm biểu tượng (i) trên mỗi món để xem ảnh thực tế (đồng hồ tự tạm dừng).';
  String get aboutB3 =>
      'Ca thường: 5 khách mỗi ca, 30 giây/khách, mở thêm món mới theo mốc lượt đúng.';
  String get aboutB4 => 'Chơi nhanh 60s: trả lời càng nhiều càng tốt trong 60 giây.';
  String get aboutB5 => 'Vô tận: có 3 mạng, thử thách phục vụ liên tục không giới hạn.';
  String get aboutB6 =>
      'Khách VIP (👑): thời gian gấp hơn nhưng thưởng gấp đôi điểm & thêm xu.';
  String get aboutB7 => 'Ôn câu sai: luyện lại các câu đã chọn nhầm, không tính giờ.';
  String get aboutB8 => 'Kiếm xu từ mỗi ca, nhiệm vụ ngày & 12 huy hiệu để nâng cấp tiệm.';
  String get aboutS1 => '40 món đồ tạp hóa quen thuộc kèm ảnh minh họa.';
  String get aboutS2 => '312 câu đố chia 5 cấp mở khóa.';
  String get aboutS3 => 'Chơi hoàn toàn ngoại tuyến.';
  String get aboutR1 => 'Ảnh minh họa các món đồ do AI tạo, không vướng bản quyền bên thứ ba.';
  String get aboutR2 => 'Nhạc nền: sáo diều không lời phong cách 9x (do AI tạo).';
  String get aboutVersion => 'Phiên bản 1.0 · Gợi nhớ tuổi thơ 9x – 2000';

  String viewPhoto(String name) => 'Xem ảnh $name';
  String get hintLabel => '💡 Gợi ý';
  String get shopTagline => 'TẠP HÓA · TỪ 1995';

  // Thành tích - còn lại
  String get statsTitle => 'Thống kê tiệm';
  String get questOpenNew => 'Mở một món mới';
  String streakDaysLine(int n) => 'Chuỗi $n ngày chơi liên tiếp';
  String get statAccuracy => 'Độ chính xác';
  String get statBestCombo => 'Combo cao nhất';
  String get statVip => 'Khách VIP';
  String get statToReview => 'Câu cần ôn';
  String claimPlus(int n) => 'Nhận +$n';
}

class StringsVi extends Strings {
  const StringsVi();
}

class StringsEn extends Strings {
  const StringsEn();

  @override
  String get appTitle => 'Tiệm Bà Tư';
  @override
  String get shopName => 'Mrs. Tu\'s Shop';

  @override
  String get home => 'Home';
  @override
  String get close => 'Close';
  @override
  String get cancel => 'Cancel';
  @override
  String get retry => 'Retry';
  @override
  String get continueLabel => 'Continue';
  @override
  String get settings => 'Settings';
  @override
  String get about => 'About';

  @override
  String get modeShift => 'Regular shift';
  @override
  String get modeBlitz => 'Blitz 60s';
  @override
  String get modeEndless => 'Endless';
  @override
  String get modeReview => 'Review mistakes';

  @override
  String get openShop => 'Open shop';
  @override
  String get otherModes => 'Other modes';
  @override
  String get cornerTitle => 'Shop corner';
  @override
  String get statCoins => 'Coins';
  @override
  String get statRecord => 'Best';
  @override
  String get statOpened => 'Unlocked';
  @override
  String get catalog => 'Catalog';
  @override
  String get upgrade => 'Shop upgrades';
  @override
  String get achievements => 'Achievements';
  @override
  String get openedOf => 'Unlocked';

  @override
  String get audioSection => 'Sound & vibration';
  @override
  String get musicLabel => 'Background music';
  @override
  String get musicSubtitle => 'Gentle kite-flute melody';
  @override
  String get sfxLabel => 'Sound effects';
  @override
  String get sfxSubtitle => 'Correct, wrong and end-of-shift sounds';
  @override
  String get hapticLabel => 'Haptic feedback';
  @override
  String get hapticSubtitle => 'A light buzz when picking an item';
  @override
  String get infoSection => 'Info';
  @override
  String get licenseLink => 'Open-source licenses';
  @override
  String get privacyPolicy => 'Privacy Policy';
  @override
  String get dataSection => 'Data';
  @override
  String get languageLabel => 'Language';
  @override
  String get languageVietnamese => 'Tiếng Việt';
  @override
  String get languageEnglish => 'English';
  @override
  String get resetProgress => 'Reset game progress';
  @override
  String get resetConfirmTitle => 'Reset progress?';
  @override
  String get resetConfirmBody =>
      'All coins, unlocked tiers, badges, records and missed questions will '
      'be erased. This cannot be undone. Are you sure?';
  @override
  String get resetAction => 'Reset';
  @override
  String get resetDone => 'Progress reset.';
  @override
  String get versionFooter => 'Mrs. Tu\'s Shop · Version 1.0';

  @override
  String get pauseTitle => 'Paused';
  @override
  String get buyHint => 'Buy a hint (50 coins)';
  @override
  String get hintNotEnoughCoins => 'Not enough coins for a hint!';

  @override
  String get shareResult => 'Share result';
  @override
  String get playAgain => 'Play again';
  @override
  String get reviewContinue => 'Review more';
  @override
  String get playNewShift => 'New shift';
  @override
  String get reviewWrong => 'Review missed rounds';
  @override
  String get score => 'Score';
  @override
  String get best => 'Best';
  @override
  String get newRecord => '🏆 New record!';

  @override
  String get aboutTitle => 'About';
  @override
  String get aboutHowTo => 'How to play';
  @override
  String get aboutInShop => 'In the shop';
  @override
  String get aboutSources => 'Sources';

  @override
  String get firstShiftStart => 'Start your first shift';

  @override
  String get catalogTitle => 'Catalog';
  @override
  String get itemPhoto => 'Photo';
  @override
  String get noPhoto => 'No photo yet';

  @override
  String get tutorialRound => 'Practice round';
  @override
  String customerProgress(int a, int b) => 'Customer $a/$b';
  @override
  String correctCount(int n) => 'Correct: $n';
  @override
  String reviewProgress(int a, int b) => 'Review $a/$b';
  @override
  String get pauseQuitTooltip => 'Pause / Quit shift';
  @override
  String get noTimer => 'No timer';
  @override
  String scoreChip(int n) => 'Score: $n';
  @override
  String get audioTooltip => 'Sound & vibration';
  @override
  String get pauseTrainingBody =>
      'Continue the practice round or head home?';
  @override
  String get pauseBody =>
      'The clock is paused. Quitting now will not save this shift.';
  @override
  String get continuePlaying => 'Continue playing';
  @override
  String get quitToHome => 'Quit to home';
  @override
  String answerIs(String name) => 'The answer is $name.';
  @override
  String doesNotFit(String name) => "$name doesn't fit:";
  @override
  String get btnPracticeDone => 'Practice done';
  @override
  String get btnEndShift => 'End shift';
  @override
  String get btnNextCustomer => 'Next customer →';
  @override
  String get btnReviewDone => 'Review done';
  @override
  String get btnNextQuestion => 'Next question →';
  @override
  String get btnContinueArrow => 'Continue →';
  @override
  String get feedbackCorrect => '✅ Perfect!';
  @override
  String get feedbackTimedOut => "⏰ Time's up!";
  @override
  String get feedbackWrong => '❌ Not quite!';

  @override
  String get bestMatch => 'Best match';
  @override
  String get yourPick => 'Your pick';

  @override
  String get upgradeTitle => 'Shop upgrades';
  @override
  String get upShelfName => 'Shelf';
  @override
  String get upSignName => 'Shop sign';
  @override
  String get upCounterName => 'Cash counter';
  @override
  String get upShelfDesc => '+2 seconds per customer (each level)';
  @override
  String get upSignDesc => 'Add honor stars to the shop sign';
  @override
  String get upCounterDesc => '+10% coins per shift (each level)';
  @override
  String levelLine(int lvl, int max, int cost) => 'Level $lvl/$max · $cost coins';
  @override
  String get maxed => 'Maxed';
  @override
  String get upgradeBtn => 'Upgrade';
  @override
  String get doneLabel => 'Done';
  @override
  String yourCoins(int n) => 'You have $n coins';
  @override
  String get upgradeSuccess => 'Upgraded!';
  @override
  String get upgradeNoCoins => 'Not enough coins!';

  @override
  String badgesHeader(int a, int b) => 'Badges ($a/$b)';
  @override
  String claimAll(int n) => 'Claim all ($n)';
  @override
  String get questsHeader => 'Quests completed:';

  @override
  String unlockedCount(int a, int b) => 'Unlocked $a/$b items';
  @override
  String openAt(int n) => 'Unlocks at $n correct answers';
  @override
  String get allOpened => 'Everything unlocked — great job!';
  @override
  String moreToOpen(int x, int y) =>
      '$x more correct answers to unlock $y new items';

  @override
  String get endBlitz => 'Time\'s up!';
  @override
  String get endEndless => 'Out of lives!';
  @override
  String get endReviewDone => 'Review complete!';
  @override
  String get endShift => 'Shift over!';
  @override
  String servedCorrect(int a) => 'Served $a customers correctly';
  @override
  String servedCorrectRe(int a, int b) => 'Served $a/$b correctly';
  @override
  String reviewedCorrect(int a, int b) => 'Review $a/$b correct';
  @override
  String answeredCorrect(int a) => 'Answered $a correctly';
  @override
  String get reviewAllDone => 'Great! Nothing left to review.';
  @override
  String reviewRemaining(int n) => '$n more to review.';
  @override
  String reviewWrongCount(int n) => 'Review missed rounds ($n)';
  @override
  String shiftScore(int n) => 'Shift score: $n';
  @override
  String questsInline(String q) => '✔ Quest: $q';
  @override
  String get newItemsBadge => '🎁 Just unlocked';

  @override
  String get questsToday => 'Today\'s quests';
  @override
  String get claimedLabel => 'Claimed';
  @override
  String claimedBadge(int a, String l) => 'Claimed +$a coins from badge "$l"!';
  @override
  String claimedAllTotal(int a) => 'Claimed +$a coins from new badges!';

  @override
  String get tutorialDoneTitle => 'Practice complete!';
  @override
  String get tutorialDoneBody =>
      'Now the real shift: 5 customers per shift, 30 seconds each. '
      'Answer faster for more points!';

  @override
  String get greetingRole => 'Mrs. Tu — shop owner';
  @override
  String get greetingLine => 'Well kiddo, what would you like to buy?';
  @override
  String get greetingOk => 'Yes, I\'m coming in!';

  @override
  String badgeLabel(String id) => switch (id) {
        'b_first' => 'First customer',
        'b_10' => 'Ten customers',
        'b_100' => 'Hundred customers',
        'b_all_items' => 'Shop master',
        'b_streak3' => '3-day streak',
        'b_high500' => 'Score 500',
        'b_combo5' => 'Combo x5',
        'b_3stars' => '3-star shift',
        'b_vip' => 'VIP care',
        'b_blitz' => 'Blitz 500',
        'b_endless' => 'Endless grit',
        'b_upgrade' => 'Nice shop',
        _ => id,
      };
  @override
  String badgeReq(String id) => switch (id) {
        'b_first' => 'Serve 1 customer correctly',
        'b_10' => 'Serve 10 customers correctly',
        'b_100' => 'Serve 100 customers correctly',
        'b_all_items' => 'Unlock all 40/40 items',
        'b_streak3' => 'Play 3 days in a row',
        'b_high500' => 'Score 500 in Regular shift',
        'b_combo5' => 'Hit a 5-answer streak',
        'b_3stars' => 'Earn 3 stars (5/5) in Regular shift',
        'b_vip' => 'Serve 3 VIP customers',
        'b_blitz' => 'Score 500 in Blitz 60s',
        'b_endless' => 'Serve 10 customers in Endless',
        'b_upgrade' => 'Upgrade 6 levels total',
        _ => id,
      };

  @override
  String get questServe10 => 'Serve 10 customers';
  @override
  String get questScore400 => 'Score 400 in one shift';
  @override
  String get questStreak3 => '3 correct answers in a row';
  @override
  String get questNewItem => 'Unlock a new item';

  @override
  String get aboutShopSub => 'A game about picking the right item for each need';
  @override
  String get aboutIntro =>
      'You run a small general store. Every customer drops by with a little '
      'story and needs exactly one suitable item. Listen closely and pick the '
      'right one from the shelf — the faster you answer, the higher you score!';
  @override
  String get aboutB1 => 'Read the customer\'s story and pick the one item that fits.';
  @override
  String get aboutB2 =>
      'Tap the (i) icon on an item to see its photo (the clock pauses automatically).';
  @override
  String get aboutB3 =>
      'Regular shift: 5 customers per shift, 30 seconds each, unlock new items at correct-answer milestones.';
  @override
  String get aboutB4 => 'Blitz 60s: answer as many as you can in 60 seconds.';
  @override
  String get aboutB5 => 'Endless: you have 3 lives — serve nonstop with no limit.';
  @override
  String get aboutB6 =>
      'VIP customers (👑): less time but double points and extra coins.';
  @override
  String get aboutB7 => 'Review mistakes: replay questions you got wrong, no timer.';
  @override
  String get aboutB8 =>
      'Earn coins each shift, daily quests & 12 badges to upgrade your shop.';
  @override
  String get aboutS1 => '40 familiar grocery items with illustrated photos.';
  @override
  String get aboutS2 => '312 puzzles across 5 unlockable tiers.';
  @override
  String get aboutS3 => 'Plays fully offline.';
  @override
  String get aboutR1 =>
      'Item illustrations are AI-generated, free of third-party copyright.';
  @override
  String get aboutR2 => 'Background music: wordless 90s-style kite-flute (AI-generated).';
  @override
  String get aboutVersion => 'Version 1.0 · A nostalgic nod to the 9x–2000s';

  @override
  String viewPhoto(String name) => 'View photo of $name';
  @override
  String get hintLabel => '💡 Hint';
  @override
  String get shopTagline => 'GROCERY · SINCE 1995';

  @override
  String get statsTitle => 'Shop stats';
  @override
  String get questOpenNew => 'Unlock a new item';
  @override
  String streakDaysLine(int n) => '$n-day play streak';
  @override
  String get statAccuracy => 'Accuracy';
  @override
  String get statBestCombo => 'Best combo';
  @override
  String get statVip => 'VIP customers';
  @override
  String get statToReview => 'To review';
  @override
  String claimPlus(int n) => 'Claim +$n';
}

/// Chuỗi hiện hành, được gán lại khi đổi ngôn ngữ (xem [TiemVuiApp]).
Strings s = const StringsVi();
