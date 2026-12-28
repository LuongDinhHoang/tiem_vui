/// Thuộc tính có cấu trúc của từng món, dùng cho [PuzzleGenerator] để sinh
/// câu đố hợp lệ (mỗi "nhu cầu" chỉ đúng 1 món thỏa mãn).
const Map<String, Set<String>> itemCaps = {
  // tier 0
  'ao_mua_co_mu': {'rain_cover', 'head_cover', 'body_cover', 'hands_free'},
  'o_che_mua': {'rain_cover', 'head_cover', 'body_cover'},
  'ung_cao_su': {'feet_dry'},
  'tui_zip': {'airtight', 'carry'},
  'den_pin': {'light', 'portable'},
  'pin_tieu': {'power'},
  'dao_roc_giay': {'cut'},
  'bang_keo_trong': {'stick'},
  'khan_microfiber': {'wipe', 'clean'},
  'hop_kin': {'airtight', 'carry', 'storage'},
  'tui_vai': {'carry', 'storage'},
  'kep_tui': {'seal', 'clip'},
  // tier 1
  'den_doi_dau': {'light', 'hands_free_light'},
  'tui_giu_nhiet': {'keep_warm', 'keep_cool', 'carry'},
  'nut_tai_chong_on': {'block_noise'},
  'bang_keo_hai_mat': {'stick'},
  'gang_tay_cao_su': {'protect_hand', 'waterproof'},
  'day_thun': {'tie'},
  // tier 2
  'keo_dan_giay': {'stick'},
  'keo_nho': {'cut'},
  'mu_rong_vanh': {'head_cover', 'sun_cover'},
  'binh_nuoc': {'hold_water', 'carry'},
  'khan_uot': {'wipe', 'hygiene'},
  'tam_bong_hai': {'clean', 'scrub'},
  // tier 3
  'bua_nho': {'hammer'},
  'tua_vit': {'screw'},
  'nen': {'light', 'heat_source'},
  'hop_quet': {'fire'},
  'thuong_day': {'measure_len'},
  'binh_xit_da_nang': {'spray', 'clean'},
  // tier 4
  'non_la': {'head_cover', 'rain_cover', 'sun_cover'},
  'guoc_moc': {'feet_dry'},
  'choi_dot': {'sweep', 'clean'},
  'ro_tre': {'carry', 'storage', 'leaky'},
  'gao_dua': {'scoop', 'hold_water'},
  'den_dau': {'light', 'heat_source'},
  'ban_ui_than': {'iron', 'heat_source'},
  'am_sanh': {'brew', 'keep_warm', 'hold_water'},
  'can_dia': {'weigh'},
  'quat_mo': {'fan', 'keep_cool'},
};

/// Một "nhu cầu" sinh câu đố: bộ thuộc tính bắt buộc + lời kể/giải thích 2 ngôn ngữ.
/// [required] phải được thiết kế sao cho chỉ đúng 1 món trong kho thỏa mãn.
class NeedSpec {
  final String id;
  final Set<String> required;
  final String scenario;
  final String dialogueVi;
  final String dialogueEn;
  final String explVi;
  final String explEn;

  const NeedSpec({
    required this.id,
    required this.required,
    required this.scenario,
    required this.dialogueVi,
    required this.dialogueEn,
    required this.explVi,
    required this.explEn,
  });
}

const List<NeedSpec> needSpecs = [
  NeedSpec(
    id: 'rain_hands_free',
    required: {'rain_cover', 'head_cover', 'body_cover', 'hands_free'},
    scenario: 'di_mua',
    dialogueVi:
        'Tôi xách đồ bằng cả hai tay mà trời mưa, cần món che cả đầu lẫn người mà không cần tay cầm.',
    dialogueEn:
        'My hands are full of bags and it\'s raining — I need something that covers head and body without holding it.',
    explVi: 'Áo mưa có mũ che cả người lẫn đầu mà hai tay vẫn rảnh.',
    explEn: 'A hooded raincoat covers body and head while keeping both hands free.',
  ),
  NeedSpec(
    id: 'weigh',
    required: {'weigh'},
    scenario: 'dong_goi_do_an',
    dialogueVi: 'Khách mua hàng khô đòi cân đúng lượng, tôi cần món cân chính xác.',
    dialogueEn: 'A customer wants dry goods weighed exactly — I need something to weigh precisely.',
    explVi: 'Cân đĩa so hàng với quả cân nên cân rất chính xác.',
    explEn: 'A balance scale compares goods to weights, so it weighs precisely.',
  ),
  NeedSpec(
    id: 'scoop',
    required: {'scoop'},
    scenario: 'sinh_hoat_phong_chung',
    dialogueVi: 'Tôi cần múc nước từ lu ra chậu mà không muốn ướt tay.',
    dialogueEn: 'I need to scoop water from the jar without wetting my hands.',
    explVi: 'Gáo dừa có cán, múc nước gọn mà không ướt tay.',
    explEn: 'A coconut ladle has a handle, scooping neatly without wet hands.',
  ),
  NeedSpec(
    id: 'sweep',
    required: {'sweep'},
    scenario: 'sinh_hoat_phong_chung',
    dialogueVi: 'Sân rụng đầy lá khô, món gì quét gom nhanh?',
    dialogueEn: 'The yard is covered in dry leaves — what sweeps them up fast?',
    explVi: 'Chổi đót quét gom lá khô nhanh.',
    explEn: 'A straw broom sweeps up dry leaves fast.',
  ),
  NeedSpec(
    id: 'iron',
    required: {'iron'},
    scenario: 'sua_do_nhe',
    dialogueVi: 'Áo quần tôi nhăn quá, món gì là phẳng được?',
    dialogueEn: 'My clothes are all wrinkled — what can press them flat?',
    explVi: 'Bàn ủi than nóng làm phẳng nếp nhăn.',
    explEn: 'A charcoal iron\'s heat smooths out wrinkles.',
  ),
  NeedSpec(
    id: 'fan',
    required: {'fan'},
    scenario: 'mat_dien',
    dialogueVi: 'Cúp điện, món gì phe phẩy tạo gió mát mà không cần điện?',
    dialogueEn: 'Power\'s out — what can make a cooling breeze without electricity?',
    explVi: 'Quạt mo phe phẩy tay tạo gió mát, không cần điện.',
    explEn: 'A palm-leaf fan makes a breeze by hand, no electricity.',
  ),
  NeedSpec(
    id: 'measure_len',
    required: {'measure_len'},
    scenario: 'sinh_hoat_phong_chung',
    dialogueVi: 'Tôi cần đo chiều dài tấm vải, món gì đo được?',
    dialogueEn: 'I need to measure the length of fabric — what can measure?',
    explVi: 'Thước dây đo được chiều dài chính xác.',
    explEn: 'A measuring tape measures length precisely.',
  ),
  NeedSpec(
    id: 'block_noise',
    required: {'block_noise'},
    scenario: 'sinh_hoat_phong_chung',
    dialogueVi: 'Xóm ồn quá, món gì chặn tiếng ồn để ngủ yên?',
    dialogueEn: 'It\'s too noisy — what blocks the noise so I can sleep?',
    explVi: 'Nút tai chặn tiếng ồn để ngủ yên.',
    explEn: 'Earplugs block noise so you can sleep.',
  ),
  NeedSpec(
    id: 'brew',
    required: {'brew'},
    scenario: 'sinh_hoat_phong_chung',
    dialogueVi: 'Khách tới nhà, món gì hãm trà nóng và giữ nhiệt lâu?',
    dialogueEn: 'Guests are here — what brews hot tea and keeps it warm?',
    explVi: 'Ấm sành giữ nhiệt, hãm trà nóng lâu.',
    explEn: 'A clay teapot holds heat, keeping tea hot.',
  ),
  NeedSpec(
    id: 'hammer',
    required: {'hammer'},
    scenario: 'sua_do_nhe',
    dialogueVi: 'Tôi cần đóng cái đinh vào tường, món gì gõ được?',
    dialogueEn: 'I need to drive a nail into the wall — what can hammer?',
    explVi: 'Búa nhỏ gõ đóng đinh vào tường.',
    explEn: 'A small hammer drives nails into the wall.',
  ),
  NeedSpec(
    id: 'screw',
    required: {'screw'},
    scenario: 'sua_do_nhe',
    dialogueVi: 'Ốc vít lỏng quá, món gì vặn chặt được?',
    dialogueEn: 'The screw is loose — what can tighten it?',
    explVi: 'Tua vít vặn chặt ốc vít lỏng.',
    explEn: 'A screwdriver tightens a loose screw.',
  ),
  NeedSpec(
    id: 'spray',
    required: {'spray'},
    scenario: 'sinh_hoat_phong_chung',
    dialogueVi: 'Tôi cần xịt nước lau cửa kính, món gì phun sương được?',
    dialogueEn: 'I need to spray the windows — what mists water?',
    explVi: 'Bình xịt phun sương nước lau cửa kính.',
    explEn: 'A spray bottle mists water to clean windows.',
  ),
  NeedSpec(
    id: 'airtight_storage',
    required: {'airtight', 'storage'},
    scenario: 'bao_quan_do',
    dialogueVi: 'Tôi muốn cất đồ khô cho kín, món gì đựng kín và mang được?',
    dialogueEn: 'I want to keep dry goods sealed — what stores airtight and carries?',
    explVi: 'Hộp kín đựng đồ khô kín hơi và mang theo được.',
    explEn: 'A sealed container stores dry goods airtight and portable.',
  ),
  NeedSpec(
    id: 'keep_temp',
    required: {'keep_warm', 'keep_cool'},
    scenario: 'bao_quan_do',
    dialogueVi: 'Tôi cần giữ hộp cơm vừa nóng vừa lạnh được, món gì giữ nhiệt?',
    dialogueEn: 'I need to keep a lunchbox warm or cold — what keeps temperature?',
    explVi: 'Túi giữ nhiệt giữ nóng hoặc lạnh cho hộp cơm.',
    explEn: 'An insulated bag keeps a lunchbox warm or cold.',
  ),
  NeedSpec(
    id: 'fire',
    required: {'fire'},
    scenario: 'mat_dien',
    dialogueVi: 'Tôi cần bật lửa để đốt, món gì tạo lửa?',
    dialogueEn: 'I need a flame to light something — what makes fire?',
    explVi: 'Hộp quẹt tạo lửa để đốt.',
    explEn: 'A matchbox makes a flame to light things.',
  ),
];
