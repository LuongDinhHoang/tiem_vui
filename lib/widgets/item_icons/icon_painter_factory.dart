import 'package:flutter/material.dart';

import 'icon_base.dart';
import 'painters_t0.dart';
import 'painters_t1.dart';
import 'painters_t2.dart';
import 'painters_t3.dart';
import 'painters_t4.dart';

class StarFallbackPainter extends ItemIconPainter {
  const StarFallbackPainter();
  @override
  void draw(Canvas canvas) {
    shape(canvas, Path()
      ..moveTo(24, 5)
      ..lineTo(29, 18)
      ..lineTo(43, 19)
      ..lineTo(33, 28)
      ..lineTo(36, 42)
      ..lineTo(24, 35)
      ..lineTo(12, 42)
      ..lineTo(15, 28)
      ..lineTo(5, 19)
      ..lineTo(19, 18)
      ..close(), fill: IconPalette.yellow, stroke: IconPalette.outline);
  }
}

ItemIconPainter? tryPainter(String key) => switch (key) {
      'ao_mua_co_mu' => const AoMuaPainter(),
      'o_che_mua' => const OCheMuaPainter(),
      'ung_cao_su' => const UngCaoSuPainter(),
      'tui_zip' => const TuiZipPainter(),
      'den_pin' => const DenPinPainter(),
      'pin_tieu' => const PinTieuPainter(),
      'dao_roc_giay' => const DaoRocGiayPainter(),
      'bang_keo_trong' => const BangKeoTrongPainter(),
      'khan_microfiber' => const KhanMicrofiberPainter(),
      'hop_kin' => const HopKinhPainter(),
      'tui_vai' => const TuiVaiPainter(),
      'kep_tui' => const KepTuiPainter(),
      'den_doi_dau' => const DenDoiDauPainter(),
      'tui_giu_nhiet' => const TuiGiuNhietPainter(),
      'nut_tai_chong_on' => const NutTaiPainter(),
      'bang_keo_hai_mat' => const BangKeoHaiMatPainter(),
      'gang_tay_cao_su' => const GangTayPainter(),
      'day_thun' => const DayThunPainter(),
      'keo_dan_giay' => const KeoDanGiayPainter(),
      'keo_nho' => const KeoNhoPainter(),
      'mu_rong_vanh' => const MuRongVanhPainter(),
      'binh_nuoc' => const BinhNuocPainter(),
      'khan_uot' => const KhanUotPainter(),
      'tam_bong_hai' => const TamBongHaiPainter(),
      'bua_nho' => const BuaNhoPainter(),
      'tua_vit' => const TuaVitPainter(),
      'nen' => const NenPainter(),
      'hop_quet' => const HopQuetPainter(),
      'thuong_day' => const ThuongDayPainter(),
      'binh_xit_da_nang' => const BinhXitPainter(),
      'non_la' => const NonLaPainter(),
      'guoc_moc' => const GuocMocPainter(),
      'choi_dot' => const ChoiDotPainter(),
      'ro_tre' => const RoTrePainter(),
      'gao_dua' => const GaoDuaPainter(),
      'den_dau' => const DenDauPainter(),
      'ban_ui_than' => const BanUiThanPainter(),
      'am_sanh' => const AmSanhPainter(),
      'can_dia' => const CanDiaPainter(),
      'quat_mo' => const QuatMoPainter(),
      _ => null,
    };

ItemIconPainter painterFor(String key) =>
    tryPainter(key) ?? const StarFallbackPainter();