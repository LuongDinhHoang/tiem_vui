#!/usr/bin/env python3
# Sinh 60 câu đố mới cho Tiệm Bà Tư, gộp vào puzzles_t{tier}_{difficulty}.json
import json, glob, random

CUST = {
    'khoi': ('Anh Khôi', '👨‍🦱'), 'tung': ('Anh Tùng', '🧑'), 'duc': ('Anh Đức', '🧑‍🔧'),
    'nam': ('Bà Năm', '👵'), 'phuc': ('Bác Phúc', '👨‍🦲'), 'tu': ('Bác Tư', '🧔'),
    'ba': ('Chú Ba', '👨'), 'dung': ('Chị Dung', '👩‍🦳'), 'hang': ('Chị Hằng', '👩‍🍳'),
    'lan': ('Chị Lan', '👩‍🦰'), 'hoa': ('Cô Hoa', '👩'), 'tham': ('Cô Thắm', '👩‍🌾'),
    'yen': ('Cô Yến', '👩‍🦱'), 'minh': ('Cậu Minh', '👦'), 'thao': ('Em Thảo', '👧'),
    'sau': ('Ông Sáu', '👴'),
}

def P(tier, diff, scen, intent, cust, dialogue, answer, wrongs, expl, wexpl):
    """wrongs: list of 5 (item_id, why_wrong)."""
    choices = [answer] + [w[0] for w in wrongs]
    return {
        'tier': tier, 'difficulty': diff, 'scenarioTag': scen, 'intentKey': intent,
        'customer': {'name': CUST[cust][0], 'emoji': CUST[cust][1]},
        'dialogue': dialogue, 'choices': choices, 'correctItemId': answer,
        'explanation': expl,
        'wrongExplanations': {wid: why for wid, why in wrongs},
    }

NEW = []

# ============ TIER 0 (10 câu: easy 4, medium 5, hard 1) ============

NEW.append(P(0, 'easy', 'di_mua', 'rain_shelter_two_people_share', 'hoa',
    'Tôi dẫn cháu nội đi học về, trời đổ mưa bất chợt. Bà cháu tôi dừng lại núp chung một món cho đỡ ướt, chọn giúp tôi nào.',
    'o_che_mua', [
        ('ao_mua_co_mu', 'Áo mưa có mũ mỗi người phải mặc một cái, bà cháu không dùng chung được.'),
        ('ung_cao_su', 'Ủng giữ chân khô thôi, mưa vẫn tạt vào người.'),
        ('den_pin', 'Đèn pin soi đường chứ không che mưa.'),
        ('tui_vai', 'Túi vải đựng đồ được, không che mưa cho hai người.'),
        ('kep_tui', 'Kẹp túi bịt miệng túi đồ ăn, không che mưa được.'),
    ],
    'Ô to đủ rộng cho hai bà cháu đứng chung một chỗ, vừa che vừa chuyện trò.',
    None))

NEW.append(P(0, 'easy', 'di_mua', 'sun_shade_walk_market_noon', 'lan',
    'Trưa nay nắng gắt, tôi bộ hành đi chợ vòng qua chợ cá. Cần món che nắng gọn nhẹ, cầm tay được, gấp lại nhét giỏ được.',
    'o_che_mua', [
        ('ao_mua_co_mu', 'Trời nắng mà mặc áo mưa thì bí nóng, mồ hôi còn nhiều hơn nắng.'),
        ('ung_cao_su', 'Ủng đi mưa chứ không chống được nắng.'),
        ('den_pin', 'Đèn pin không che nắng.'),
        ('tui_vai', 'Túi vải đội lên đầu trông không ổn, vải thấm nóng.'),
        ('dao_roc_giay', 'Dao rọc giấy để cắt carton, không che nắng.'),
    ],
    'Ô che mưa che được cả nắng, gấp gọn cầm tay, về nhà gác cửa sổ tiện lắm.',
    None))

NEW.append(P(0, 'medium', 'di_mua', 'rain_cover_without_touching_hair', 'yen',
    'Tôi vừa xịt tóc ở tiệm về thì trời mưa. Mặc áo mưa chùm lên thì tóc hư hết công sức. Có món nào che mưa mà không đụng vào tóc tôi không?',
    'o_che_mua', [
        ('ao_mua_co_mu', 'Áo mưa có mũ trùm qua đầu, tóc mới xịt sẽ bị ép hư ngay.'),
        ('ung_cao_su', 'Ủng chỉ giữ chân khô, tóc vẫn ướt tạt mưa.'),
        ('tui_vai', 'Túi vải không che mưa.'),
        ('den_pin', 'Đèn pin không che mưa.'),
        ('kep_tui', 'Kẹp túi không che được mưa.'),
    ],
    'Ô che mưa giữ khoảng cách với đầu, tóc vẫn nguyên vẹn, che mưa vẫn tốt.',
    None))

NEW.append(P(0, 'easy', 'di_mua', 'bag_strong_carry_rice_5kg', 'ba',
    'Cho tôi cái túi đựng 5 ký gạo, xách bộ hành về tận xóm, đường xa. Túi mỏng rách là toi công gạo.',
    'tui_vai', [
        ('tui_zip', 'Túi zip nhỏ xíu đựng đồ để tủ, 5 ký gạo là bung khoé ngay.'),
        ('hop_kin', 'Hộp kín cứng cáp nhưng đựng gạo đổ vào là khó lấy ra, vác cũng nặng thêm.'),
        ('dao_roc_giay', 'Dao rọc giấy là dao, không phải túi.'),
        ('den_pin', 'Đèn pin không đựng được gạo.'),
        ('kep_tui', 'Kẹp túi chỉ kẹp miệng túi, không phải túi.'),
    ],
    'Túi vải dày, quai may chắc, xách 5 ký gạo đi xa không lo rách, dùng lại được.',
    None))

NEW.append(P(0, 'medium', 'dong_goi_do_an', 'bag_wrap_gift_banh_chung', 'hang',
    'Tôi gói mấy cái bánh chưng gửi lên bà ngoại. Cần cái đựng sạch sẽ, gói lại được, trông có vẻ quà biếu.',
    'tui_vai', [
        ('tui_zip', 'Túi zip nhìn như túi đựng tủ lạnh, biếu bà ngoại thì thiếu trang trọng.'),
        ('bang_keo_trong', 'Băng keo dán carton, không đựng bánh được.'),
        ('khan_microfiber', 'Khăn microfiber lau bụi, không gói quà được.'),
        ('hop_kin', 'Hộp kín đựng đồ khô nhỏ, bánh chưng to nhét không vừa.'),
        ('kep_tui', 'Kẹp túi không đựng được bánh.'),
    ],
    'Túi vải sạch, gói bánh cẩn thận được, nhìn như quà biếu tết lịch sự.',
    None))

NEW.append(P(0, 'medium', 'sinh_hoat_phong_chung', 'bag_reusable_daily_shopping', 'dung',
    'Tôi đi chợ mỗi sáng, ghét nhận túi nilông rồi vứt đầy thùng rác. Có món nào xách đi chợ dùng lại hoài không?',
    'tui_vai', [
        ('tui_zip', 'Túi zip nhỏ đựng đồ ăn trong tủ, không xách rau cá được.'),
        ('hop_kin', 'Hộp kín đựng đồ khô thì được, đựng rau cá ướt thì bất tiện.'),
        ('den_pin', 'Đèn pin không phải túi đi chợ.'),
        ('pin_tieu', 'Pin tiểu không đựng được gì.'),
        ('kep_tui', 'Kẹp túi không phải túi xách.'),
    ],
    'Túi vải giặt được, xách đi chợ mỗi ngày, bền dùng cả năm không bỏ rác.',
    None))

NEW.append(P(0, 'easy', 'mat_dien', 'battery_for_wall_clock', 'nam',
    'Cái đồng hồ treo tường nhà tôi đứng im từ hôm qua. Mở lưng ra thấy hết pin cỡ nhỏ. Cho tôi đúng loại pin thay vào.',
    'pin_tieu', [
        ('den_pin', 'Đèn pin là cái đèn, không phải pin thay cho đồng hồ.'),
        ('dao_roc_giay', 'Dao rọc giấy không phải pin.'),
        ('bang_keo_trong', 'Băng keo trong không phải pin.'),
        ('tui_zip', 'Túi zip không phải pin.'),
        ('ung_cao_su', 'Ủng cao su không phải pin.'),
    ],
    'Pin tiểu đúng cỡ pin đồng hồ treo tường, thay vào là chạy ngay.',
    None))

NEW.append(P(0, 'medium', 'mat_dien', 'battery_for_remote_movie_night', 'tu',
    'Tối nay cả nhà ngồi xem bóng đá, bấm điều khiển mà tivi không nghe lời. Lắc lắc thì được một chút, chắc hết pin rồi. Cho tôi pin thay.',
    'pin_tieu', [
        ('den_pin', 'Đèn pin chiếu sáng, không phải pin của điều khiển.'),
        ('hop_kin', 'Hộp kín không phải pin.'),
        ('khan_microfiber', 'Khăn microfiber lau chùi được, không phải pin.'),
        ('dao_roc_giay', 'Dao rọc giấy không phải pin.'),
        ('kep_tui', 'Kẹp túi không phải pin.'),
    ],
    'Pin tiểu đúng loại pin điều khiển, thay vào là cả nhà xem phim vui vẻ.',
    None))

NEW.append(P(0, 'medium', 'di_mua', 'boots_wade_flooded_alley_market', 'tham',
    'Hẻm nhà tôi mưa lớn là ngập tới bắp chân, sáng nay vẫn chưa rút. Tôi phải lội ra chợ mua đồ ăn sáng. Cho tôi món đi ngập nước không thấm.',
    'ung_cao_su', [
        ('ao_mua_co_mu', 'Áo mưa che người trên, chân lội nước vẫn ướt.'),
        ('o_che_mua', 'Ô che mưa từ trên xuống, nước hẻm vẫn ngập chân.'),
        ('den_pin', 'Đèn pin không giúp lội nước.'),
        ('tui_vai', 'Túi vải thấm nước, đi ngập là ướt đồ.'),
        ('kep_tui', 'Kẹp túi không giúp gì khi lội nước.'),
    ],
    'Ủng cao su cao cổ, lội hẻm ngập nước chân vẫn khô ráo.',
    None))

NEW.append(P(0, 'hard', 'da_ngoai', 'boots_muddy_riverbank_fishing', 'sau',
    'Cuối tuần tôi ra bờ sông câu cá, bờ lầy lội mà giày thường thì dính bùn còn trơn tuột. Chân phải đứng bến ngập nước. Chọn món nào đây?',
    'ung_cao_su', [
        ('ao_mua_co_mu', 'Áo mưa che người, không giúp chân đứng bùn lầy.'),
        ('den_pin', 'Đèn pin soi đêm được, chân vẫn lún bùn.'),
        ('khan_microfiber', 'Khăn lau được cá, không đứng được bờ lầy.'),
        ('dao_roc_giay', 'Dao rọc giấy không giúp gì trên bờ sông.'),
        ('tui_zip', 'Túi zip đựng mồi được, không đứng được bùn.'),
    ],
    'Ủng cao su không thấm nước, đế bám bùn, đứng bờ lầy cả buổi chân vẫn khô.',
    None))

# ============ TIER 1 (12 câu: easy 5, medium 5, hard 2) ============

NEW.append(P(1, 'easy', 'dong_goi_do_an', 'gloves_knead_salt_eggs', 'hang',
    'Tôi muối trứng vịt, phải bóp đều trứng với bột muối và rượu. Không muốn muối cay vào tay, móng tay mới sơn nữa. Cho tôi món.',
    'gang_tay_cao_su', [
        ('khan_microfiber', 'Khăn microfiber lau khô tay, không bóp trứng được.'),
        ('tui_zip', 'Túi zip đựng trứng ủ được, không bóp được.'),
        ('den_doi_dau', 'Đèn đội đầu chiếu sáng, không thay tay được.'),
        ('day_thun', 'Dây thun buộc miệng hũ, không bóp trứng được.'),
        ('kep_tui', 'Kẹp túi kẹp miệng túi, không bóp trứng.'),
    ],
    'Găng tay cao su đeo vào bóp trứng muối thoải mái, muối không dính tay, xong tháo ra là sạch.',
    None))

NEW.append(P(1, 'easy', 'sua_do_nhe', 'gloves_handle_greasy_bike_chain', 'duc',
    'Chiếc xe máy của tôi dây xích khô dầu, tôi tự bôi lại. Dầu máy dính tay thì rửa cả buổi không hết. Có món nào giúp tay không dính dầu không?',
    'gang_tay_cao_su', [
        ('khan_microfiber', 'Khăn microfiber lau tay sau khi dính, không ngăn được dính.'),
        ('tui_zip', 'Túi zip không đeo được vào tay.'),
        ('den_doi_dau', 'Đèn đội đầu chiếu soi, không chống dầu.'),
        ('day_thun', 'Dây thun không che tay được.'),
        ('dao_roc_giay', 'Dao rọc giấy không liên quan.'),
    ],
    'Găng tay cao su chống dầu, bôi xích thoải mái, tháo ra tay sạch sẽ.',
    None))

NEW.append(P(1, 'medium', 'sinh_hoat_phong_chung', 'gloves_unclog_sink_hair', 'dung',
    'Bồn rửa chén nhà tôi thoát nước chậm, tôi lội tay vào gỡ búi tóc trong ống. Nghĩ đến đã nổi hết da gà. Cho tôi món để tay không chạm mấy thứ đó.',
    'gang_tay_cao_su', [
        ('khan_microfiber', 'Khăn microfiber lau bồn được, không dám thò vào ống thoát nước.'),
        ('day_thun', 'Dây thun không gỡ được tóc trong ống.'),
        ('tui_zip', 'Túi zip không giúp gì cho ống thoát nước.'),
        ('den_doi_dau', 'Đèn đội đầu chiếu sáng trong ống được nhưng tay vẫn phải chạm.'),
        ('kep_tui', 'Kẹp túi không gỡ được búi tóc.'),
    ],
    'Găng tay cao su đeo vào thò tay gỡ thoải mái, bẩn thì tháo bỏ rửa, tay không chạm gì hết.',
    None))

NEW.append(P(1, 'medium', 'bao_quan_do', 'gloves_sort_fresh_chili', 'tham',
    'Sáng nay tôi nhận mớ ớt tươi về phân loại đóng giỏ. ớt tươi bóp nhiều là tay rát bỏng cả buổi. Cho tôi món để tay đỡ rát.',
    'gang_tay_cao_su', [
        ('khan_microfiber', 'Khăn microfiber lau mồ hôi được, không chống được cay ớt.'),
        ('tui_zip', 'Túi zip đựng ớt được, không bảo vệ tay khi bóp.'),
        ('day_thun', 'Dây thun buộc giỏ ớt được, không che tay.'),
        ('tui_giu_nhiet', 'Túi giữ nhiệt đựng đồ nóng lạnh, không đeo tay được.'),
        ('bang_keo_trong', 'Băng keo trong không che tay khi bóp ớt.'),
    ],
    'Găng tay cao su cách được dầu cay của ớt, phân loại cả giỏ tay vẫn bình thường.',
    None))

NEW.append(P(1, 'easy', 'sinh_hoat_phong_chung', 'earplugs_block_karaoke_noise', 'nam',
    'Hàng xóm cạnh nhà tôi hát karaoke tới khuya, tiếng loa ù ù qua tường. Tôi già rồi ngủ không sâu, cần món bịt tai cho êm. Bà tư có gì không?',
    'nut_tai_chong_on', [
        ('den_doi_dau', 'Đèn đội đầu chiếu sáng, không làm giảm tiếng ồn.'),
        ('tui_giu_nhiet', 'Túi giữ nhiệt không bịt tai được.'),
        ('khan_microfiber', 'Khăn microfiber không bịt tai được.'),
        ('pin_tieu', 'Pin tiểu không liên quan tiếng ồn.'),
        ('tui_zip', 'Túi zip không bịt tai được.'),
    ],
    'Nút tai chống ồn nhét vào tai, tiếng loa karaoke vơi hẳn, bà ngủ được giấc.',
    None))

NEW.append(P(1, 'medium', 'di_lam', 'earplugs_day_sleep_night_shift', 'khoi',
    'Tôi làm ca đêm ở xí nghiệp, về nhà ngủ ban ngày mà phố xe cộ, tiếng chợ ồn ào. Cần món cho ngủ ngày được sâu giấc.',
    'nut_tai_chong_on', [
        ('den_doi_dau', 'Đèn đội đầu không giúp ngủ ngày.'),
        ('tui_giu_nhiet', 'Túi giữ nhiệt không bịt tai.'),
        ('bang_keo_hai_mat', 'Băng keo hai mặt dán đồ, không bịt tai.'),
        ('pin_tieu', 'Pin tiểu không giảm tiếng ồn.'),
        ('o_che_mua', 'Ô che mưa không giúp ngủ.'),
    ],
    'Nút tai chống ôn bịt tiếng xe cộ chợ búa, ngủ ban ngày vẫn sâu giấc.',
    None))

NEW.append(P(1, 'hard', 'da_ngoai', 'earplugs_focus_archery_practice', 'minh',
    'Em tập bắn cung ở sân, cần tĩnh tâm hoàn toàn, nhưng tiếng chim và đám bạn nghịch ồn quá. Có món nào giúp em tập trung không?',
    'nut_tai_chong_on', [
        ('den_doi_dau', 'Đèn đội đầu chiếu sáng, còn tiếng ồn thì không giảm được.'),
        ('gang_tay_cao_su', 'Găng tay bảo vệ tay, không giúp tập trung.'),
        ('day_thun', 'Dây thun không bịt tai.'),
        ('tui_giu_nhiet', 'Túi giữ nhiệt không liên quan.'),
        ('kep_tui', 'Kẹp túi không giúp tập trung.'),
    ],
    'Nút tai chống ồn vơi bớt tiếng ồn xung quanh, giữ được sự tĩnh lặng cần cho ngắm bắn.',
    None))

NEW.append(P(1, 'easy', 'bao_quan_do', 'rubber_band_bundle_veggies', 'tham',
    'Tôi mua bó rau muống, hẹ với hành lá về, muốn chia từng bó nhỏ buộc lại gọn để cất tủ lạnh và đem cho hàng xóm. Cho tôi món buộc bó rau.',
    'day_thun', [
        ('kep_tui', 'Kẹp cứng kẹp miệng túi được, không buộc bó rau tròn được.'),
        ('bang_keo_trong', 'Băng keo dán dính lá rau, rã ra rách lá.'),
        ('hop_kin', 'Hộp kín đựng được rau nhưng không buộc bó được.'),
        ('tui_zip', 'Túi zip đựng rau được, không chia bó được.'),
        ('dao_roc_giay', 'Dao rọc giấy không buộc rau.'),
    ],
    'Dây thun co giãn quấn quanh bó rau, buộc gọn từng bó, mở ra dùng lại được.',
    None))

NEW.append(P(1, 'medium', 'dong_goi_do_an', 'rubber_band_bundle_spring_rolls', 'hang',
    'Tôi chiên chả giò vànem cho đám giỗ, muốn bó từng đám nhỏ cho chắc chắn khi xếp vào giỏ mang đi. Món nào bó được đồ ăn nóng ấm đó?',
    'day_thun', [
        ('kep_tui', 'Kẹp túi kẹp miệng túi, không bó chả giò được.'),
        ('bang_keo_trong', 'Băng keo trong không dùng cho đồ ăn được.'),
        ('tui_vai', 'Túi vải đựng cả giỏ được, không chia bó nhỏ được.'),
        ('tui_zip', 'Túi zip đựng được nhưng không bó từng đám.'),
        ('dao_roc_giay', 'Dao rọc giấy không bó được chả giò.'),
    ],
    'Dây thun chịu được đồ ăn nóng, bó từng đám chả giò gọn gàng, tháo ra không dính gì.',
    None))

NEW.append(P(1, 'medium', 'sua_do_nhe', 'rubber_band_improve_tool_grip', 'duc',
    'Cán tua vít nhà tôi bị mòn trơn, tay mồ hôi là tuột. Tôi không muốn mua mới, chỉ cần quấn gì đó quanh cán cho cầm chắc. Bà có món nào không?',
    'day_thun', [
        ('bang_keo_trong', 'Băng keo trong quấn được nhưng trơn, không tăng độ bám.'),
        ('bang_keo_hai_mat', 'Băng keo hai mặt dán dính cả tay, xoay tua vít không nổi.'),
        ('gang_tay_cao_su', 'Găng tay đeo tay được nhưng cán tua vít vẫn trơn.'),
        ('dao_roc_giay', 'Dao rọc giấy không giúp cán tua vít.'),
        ('kep_tui', 'Kẹp túi không quấn quanh cán được.'),
    ],
    'Dây thun quấn nhiều vòng quanh cán, cao su tăng ma sát, cầm chắc không tuột.',
    None))

NEW.append(P(1, 'easy', 'sua_do_nhe', 'double_tape_stick_hook_tile', 'lan',
    'Tôi muốn treo móc chùm khóa trong nhà bếp, tường gạch men mới tô lại, không muốn khoan lỗ. Có món nào dán móc lên tường gạch không?',
    'bang_keo_hai_mat', [
        ('bang_keo_trong', 'Băng keo trong dán giấy carton thì dính, treo đồ nặng thì tuột.'),
        ('dao_roc_giay', 'Dao rọc giấy không dán được móc.'),
        ('kep_tui', 'Kẹp túi không dán tường được.'),
        ('den_doi_dau', 'Đèn đội đầu không dán móc.'),
        ('day_thun', 'Dây thun không dán móc lên tường gạch được.'),
    ],
    'Băng keo hai mặt dán chặt móc lên gạch men, chịu được chùm khóa, không cần khoan.',
    None))

NEW.append(P(1, 'hard', 'sinh_hoat_phong_chung', 'double_tape_fix_slipping_doormat', 'phuc',
    'Tấm thảm lót chân cửa nhà tôi cứ trượt qua trượt lại, bà nhà tôi suýt ngã lần nào cũng vì nó. Có món nào cố định thảm xuống sàn không?',
    'bang_keo_hai_mat', [
        ('bang_keo_trong', 'Băng keo trong dính giấy thì được, dán thảm đi lại nhiều lần là bong.'),
        ('day_thun', 'Dây thun không dán thảm xuống sàn được.'),
        ('gang_tay_cao_su', 'Găng tay không cố định thảm.'),
        ('khan_microfiber', 'Khăn microfiber lót dưới thảm thì trượt thêm.'),
        ('kep_tui', 'Kẹp túi không giữ thảm được.'),
    ],
    'Băng keo hai mặt dán bốn góc thảm xuống sàn, giẫy bao nhiêu cũng không trượt.',
    None))

# ============ TIER 2 (20 câu: easy 4, medium 8, hard 8) ============

NEW.append(P(2, 'easy', 'sua_do_nhe', 'glue_fix_toy_car_wheel', 'minh',
    'Bánh xe chiếc xe đồ chơi của em gãy đôi, em muốn dán lại cho chạy tiếp. Món nào dán nhựa chắc nhất bà ơi?',
    'keo_dan_giay', [
        ('keo_nho', 'Kéo nhỏ cắt đồ, không dán được bánh xe.'),
        ('bang_keo_hai_mat', 'Băng keo hai mặt dán tường thì được, bánh xe quay liên tục thì bong.'),
        ('dao_roc_giay', 'Dao rọc giấy không dán được.'),
        ('day_thun', 'Dây thun buộc tạm được nhưng xe chạy bánh lại văng.'),
        ('gang_tay_cao_su', 'Găng tay không dán đồ chơi.'),
    ],
    'Keo dán giấy dính chắc nhựa, dán bánh xe xong chờ khô là xe chạy lại được.',
    None))

NEW.append(P(2, 'medium', 'sua_do_nhe', 'glue_reattach_shoe_sole', 'tung',
    'Đế đôi giày đi làm của tôi bong ra một mảng, đi mưa nước lọt vào ướt hết tất. Không muốn vứt giày còn mới, có món nào dán đế lại không?',
    'keo_dan_giay', [
        ('keo_nho', 'Kéo nhỏ không dán được đế giày.'),
        ('bang_keo_trong', 'Băng keo trong dán giấy, giẫy lên là bong ngay.'),
        ('bang_keo_hai_mat', 'Băng keo hai mặt chịu không nổi sức giẫy của người.'),
        ('dao_roc_giay', 'Dao rọc giấy không dán giày.'),
        ('day_thun', 'Dây thun buộc tạm được, đi vài bước là tuột.'),
    ],
    'Keo dán giấy kết dính chắc đế giày, chịu được giẫy đi mưa, khô xong đi lại bình thường.',
    None))

NEW.append(P(2, 'hard', 'bao_quan_do', 'glue_repair_cracked_porcelain_bowl', 'nam',
    'Chiếc bát sứ men lam của bà bị mẻ miệng, bà tiếc lắm vì là của cố nội để lại. Có món nào dán lại cho dùng được, không độc hại với đồ ăn không?',
    'keo_dan_giay', [
        ('keo_nho', 'Kéo nhỏ không dán được sứ.'),
        ('bang_keo_hai_mat', 'Băng keo hai mặt dán tường thì được, bát đựng canh nóng thì bong và không sạch.'),
        ('tam_bong_hai', 'Tấm bọt biển rửa chén, không dán được sứ.'),
        ('khan_uot', 'Khăn ướt lau chén, không dán được.'),
        ('dao_roc_giay', 'Dao rọc giấy không giúp dán sứ.'),
    ],
    'Keo dán giấy trong suốt dán mảnh sứ chắc, khô rồi dùng được, không nhìn thấy vết dán.',
    None))

NEW.append(P(2, 'hard', 'sinh_hoat_phong_chung', 'glue_fix_loose_chair_leg_joint', 'sau',
    'Cái ghế gỗ nhà tôi khớp mộng chân bị lỏng, ngồi nghiêng là kêu cót két. Vặn ốc không có ốc, đinh thì làm nứt gỗ. Món nào làm cho khớp gỗ chặt lại?',
    'keo_dan_giay', [
        ('keo_nho', 'Kéo nhỏ không làm chặt khớp gỗ.'),
        ('bang_keo_trong', 'Băng keo trong không kết dính gỗ chắc được.'),
        ('day_thun', 'Dây thun buộc tạm được, ghế vẫn kêu khi ngồi.'),
        ('dao_roc_giay', 'Dao rọc giấy không giúp khớp mộng.'),
        ('tam_bong_hai', 'Tấm bọt biển không dán gỗ.'),
    ],
    'Keo dán giấy thấm vào khớp mộng, ép chân ghế chờ khô, ghế chắc như mới.',
    None))

NEW.append(P(2, 'easy', 'da_ngoai', 'wide_hat_farm_sun_all_day', 'tham',
    'Tôi ra đồng làm cả ngày, nắng chang chang, hai tay phải bưng mớ cỏ và dắt con bê. Cần món che nắng mà không chiếm tay.',
    'mu_rong_vanh', [
        ('o_che_mua', 'Ô che nắng được nhưng chiếm một tay, tôi hai tay đều bận.'),
        ('ao_mua_co_mu', 'Áo mưa mặc cả ngày ngoài nắng thì nóng bức, mồ hôi không thoát.'),
        ('den_doi_dau', 'Đèn đội đầu không che nắng.'),
        ('khan_microfiber', 'Khăn microfiber lau mồ hôi được, không che nắng đủ.'),
        ('kep_tui', 'Kẹp túi không che nắng.'),
    ],
    'Mũ rộng vành đội lên đầu che nắng cả ngày, hai tay thoải mái làm việc.',
    None))

NEW.append(P(2, 'medium', 'di_mua', 'wide_hat_drizzle_sun_cycling', 'khoi',
    'Tôi đạp xe đi làm buổi sáng, trời mưa phùn lất phất lại có lúc nắng hửng. Mặc áo mưa thì nóng, cầm ô thì một tay lái nguy hiểm. Chọn giúp tôi.',
    'mu_rong_vanh', [
        ('o_che_mua', 'Cầm ô mà đạp xe thì một tay lái, mưa phùn gió ngang ô còn bị giật.'),
        ('ao_mua_co_mu', 'Áo mưa che mưa tốt nhưng đạp xe mưa phùn là bí nóng, tới nơi ướt mồ hôi.'),
        ('den_doi_dau', 'Đèn đội đầu chiếu sáng, không che mưa phùn.'),
        ('gang_tay_cao_su', 'Găng tay không che mưa.'),
        ('tui_zip', 'Túi zip không che mưa.'),
    ],
    'Mũ rộng vành che được mưa phùn lẫn nắng, đội trên đầu, hai tay lái xe thoải mái.',
    None))

NEW.append(P(2, 'medium', 'di_lam', 'wide_hat_gardening_hands_free', 'yen',
    'Tôi làm vườn, tỉa cây và nhổ cỏ cả buổi ngoài trời. Nắng chiếu thẳng vào mặt và cổ, tay thì bẩn đất không muốn đưa lên che. Cho tôi món.',
    'mu_rong_vanh', [
        ('o_che_mua', 'Ô cắm cạnh gốc được nhưng gió thổi đổ, tay lại phải giữ.'),
        ('ao_mua_co_mu', 'Áo mưa che nắng được nhưng làm vườn mặc áo kín là nóng bức.'),
        ('keo_nho', 'Kéo nhỏ để cắt tỉa, không che nắng.'),
        ('gang_tay_cao_su', 'Găng tay bảo vệ tay, cổ vẫn cháy nắng.'),
        ('day_thun', 'Dây thun không che nắng.'),
    ],
    'Mũ rộng vành che mặt cổ, đội đầu làm vườn cả buổi, tay không cần đưa lên.',
    None))

NEW.append(P(2, 'hard', 'sinh_hoat_phong_chung', 'wide_hat_elderly_market_walk', 'nam',
    'Tôi già rồi hay đi bộ vòng chợ buổi sáng cho khỏe, nắng sớm mà đi lâu cũng choáng. Tay tôi xách giỏ cá với bó rau, không rảnh. Món nào che nắng nhẹ nhàng cho người già?',
    'mu_rong_vanh', [
        ('o_che_mua', 'Ô che được nắng nhưng phải cầm, tay bà xách đầy rồi.'),
        ('ao_mua_co_mu', 'Áo mưa mặc đi chợ nắng sớm thì bí nóng, người già không chịu nổi.'),
        ('den_doi_dau', 'Đèn đội đầu không che nắng.'),
        ('khan_uot', 'Khăn ướt lau mát được, không che nắng.'),
        ('tam_bong_hai', 'Tấm bọt biển không che nắng.'),
    ],
    'Mũ rộng vành nhẹ tênh đội trên đầu, che nắng suốt đường đi bộ, tay bà xách thoải mái.',
    None))

NEW.append(P(2, 'easy', 'sinh_hoat_phong_chung', 'wet_wipe_clean_table_after_kids', 'dung',
    'Hai đứa nhỏ nhà tôi ăn cơm rơi vãi tung tóe, bàn ăn dính cơm với canh. Tôi cần món lau nhanh cho sạch, không cần lôi khăn giặt phơi phức tạp.',
    'khan_uot', [
        ('khan_microfiber', 'Khăn microfiber lau được nhưng phải giặt phơi lại, không tiện bằng khăn dùng một lần.'),
        ('tam_bong_hai', 'Tấm bọt biển cọ chén thì tốt, lau bàn ăn thì để lại nước dơ.'),
        ('gang_tay_cao_su', 'Găng tay không lau bàn.'),
        ('tui_zip', 'Túi zip không lau bàn được.'),
        ('kep_tui', 'Kẹp túi không lau bàn.'),
    ],
    'Khăn ướt lau một phát sạch cơm canh, lau xong vứt luôn, bàn thơm tho.',
    None))

NEW.append(P(2, 'medium', 'dong_goi_do_an', 'wet_wipe_clean_hands_outdoor_meal', 'ba',
    'Bàn tôi dọn cơm trưa ngoài sân cho đám thợ, chỗ đó không có vòi nước rửa tay. Món nào cho mọi người lau tay sạch trước khi ăn?',
    'khan_uot', [
        ('khan_microfiber', 'Khăn microfiber lau khô, không diệt được dầu mỡ trên tay, lại phải giặt.'),
        ('tam_bong_hai', 'Tấm bọt biển phải có nước xả mới dùng được.'),
        ('binh_nuoc', 'Bình nước đổ rửa được nhưng tốn nước, tay vẫn không sạch dầu.'),
        ('gang_tay_cao_su', 'Găng tay không lau sạch tay.'),
        ('tui_vai', 'Túi vải không lau tay được.'),
    ],
    'Khăn ướt mỗi người lau một tờ, tay sạch dầu mỡ, không cần nước, vứt tờ dùng rồi.',
    None))

NEW.append(P(2, 'hard', 'bao_quan_do', 'wet_wipe_fridge_shelf_stain', 'lan',
    'Trong tủ lạnh nhà tôi có mảnh thịt cá nhỏm chảy nước, vết bẩn đóng cứng trên mâm kính, tôi không muốn xách cả mâm ra xả nước. Món nào lau sạch ngay trong tủ?',
    'khan_uot', [
        ('khan_microfiber', 'Khăn microfiber lau được nhưng vết cá đóng cứng cần ẩm lâu, khăn khô phải xả nước trước.'),
        ('tam_bong_hai', 'Tấm bọt biển cọ được nhưng phải nhúng nước, trong tủ lạnh không tiện.'),
        ('gang_tay_cao_su', 'Găng tay không tự lau được.'),
        ('binh_nuoc', 'Bình nước không đổ được vào tủ lạnh.'),
        ('day_thun', 'Dây thun không lau được.'),
    ],
    'Khăn ướt thấm sẵn dung dịch, lau vết bẩn đóng cứng ngay trong tủ, không cần xả nước.',
    None))

NEW.append(P(2, 'easy', 'dong_goi_do_an', 'sponge_wash_nonstick_pans', 'hang',
    'Chảo chống dính nhà tôi trầy là hỏng luôn lớp chống dính. Món nào rửa chảo mà không làm trầy lớp đó?',
    'tam_bong_hai', [
        ('khan_uot', 'Khăn ướt lau tay và bàn, cọ chảo dầu mỡ không nổi.'),
        ('khan_microfiber', 'Khăn microfiber lau bụi thì mịn, cọ vết cháy chảo thì không đủ sức.'),
        ('dao_roc_giay', 'Dao rọc giấy không dùng để rửa chảo.'),
        ('bang_keo_trong', 'Băng keo trong không rửa chảo.'),
        ('day_thun', 'Dây thun không rửa chảo.'),
    ],
    'Tấm bọt biển mềm mại, cọ sạch dầu mỡ mà không trầy lớp chống dính của chảo.',
    None))

NEW.append(P(2, 'medium', 'sinh_hoat_phong_chung', 'sponge_scrub_sink_stains', 'tu',
    'Bồn rửa chén inox nhà tôi đóng ố vàng quanh miệng cống, nhìn già nua lắm. Món nào cọ cho sạch ố mà không cần móng tay?',
    'tam_bong_hai', [
        ('khan_uot', 'Khăn ướt lau nhẹ được, cọ vết ố cứng thì không đủ lực.'),
        ('khan_microfiber', 'Khăn microfiber lau bụi thì được, vết ố cứng cần miếng cọ có độ mài.'),
        ('dao_roc_giay', 'Dao rọc giấy không dùng cọ bồn.'),
        ('keo_nho', 'Kéo nhỏ không cọ được bồn.'),
        ('day_thun', 'Dây thun không cọ được.'),
    ],
    'Tấm bọt biển mặt cọ hơi sần, cọ vết ố bồn inox sạch bóng mà không xước.',
    None))

NEW.append(P(2, 'hard', 'bao_quan_do', 'sponge_wipe_veggie_drawer_damp', 'hoa',
    'Ngăn đựng rau trong tủ lạnh nhà tôi hay đọng hơi ẩm, rau để hai ba ngày là úa. Tôi muốn món lau khô thoáng ngăn rau mỗi lần sắp xếp. Chọn giúp tôi.',
    'tam_bong_hai', [
        ('khan_uot', 'Khăn ướt thì ẩm thêm, lau khô ngăn rau là phản tác dụng.'),
        ('khan_microfiber', 'Khăn microfiber thấm nước tốt nhưng lau xong phải giặt phơi, dùng trong tủ lạnh không tiện.'),
        ('gang_tay_cao_su', 'Găng tay không lau được.'),
        ('binh_nuoc', 'Bình nước không giúp lau khô.'),
        ('day_thun', 'Dây thun không lau được.'),
    ],
    'Tấm bọt biển khô thấm sạch hơi ẩm trên mâm ngăn rau, lau nhanh, để ráo dùng lại.',
    None))

NEW.append(P(2, 'medium', 'da_ngoai', 'water_bottle_long_walk_hydration', 'tung',
    'Tôi hay đi bộ đường dài buổi chiều cho khỏe, mồ hôi ra nhiều, cổ họng khô. Cần món mang theo nước uống dọc đường, gọn nhẹ.',
    'binh_nuoc', [
        ('tui_giu_nhiet', 'Túi giữ nhiệt đựng được chai nước nhưng bản thân nó không chứa nước.'),
        ('khan_uot', 'Khăn ướt lau mát được, không uống được.'),
        ('mu_rong_vanh', 'Mũ rộng vành che nắng, không đựng nước.'),
        ('tui_vai', 'Túi vải đựng chai được nhưng không có nước trong đó.'),
        ('day_thun', 'Dây thun không đựng nước.'),
    ],
    'Bình nước đựng đầy mang theo, vừa đi vừa uống, gọn trong tay.',
    None))

NEW.append(P(2, 'medium', 'di_lam', 'water_bottle_refill_work_desk', 'yen',
    'Tôi ngồi bàn giấy cả ngày hay quên uống nước, da dẻ khô. Cần món để nước trên bàn, nhìn thấy là uống, hết thì mang ra vòi châm lại.',
    'binh_nuoc', [
        ('tui_giu_nhiet', 'Túi giữ nhiệt giữ nhiệt độ cho chai, không phải bình đựng nước.'),
        ('khan_uot', 'Khăn ướt không phải nước uống.'),
        ('tam_bong_hai', 'Tấm bọt biển không liên quan.'),
        ('kep_tui', 'Kẹp túi không đựng nước.'),
        ('den_doi_dau', 'Đèn đội đầu không đựng nước.'),
    ],
    'Bình nước đặt trên bàn làm việc, nhìn thấy là nhớ uống, mang đi châm nước tiện.',
    None))

NEW.append(P(2, 'hard', 'sinh_hoat_phong_chung', 'water_bottle_track_daily_intake', 'duc',
    'Bác sĩ dặn tôi mỗi ngày phải uống đủ hai lít nước, nhưng tôi uống từng ngụm nhỏ nên không nhớ đã uống bao nhiêu. Cần món giúp tôi đếm được nước đã uống.',
    'binh_nuoc', [
        ('tui_giu_nhiet', 'Túi giữ nhiệt không cho biết đã uống bao nhiêu.'),
        ('khan_uot', 'Khăn ướt không liên quan.'),
        ('tam_bong_hai', 'Tấm bọt biển không liên quan.'),
        ('mu_rong_vanh', 'Mũ rộng vành không liên quan.'),
        ('day_thun', 'Dây thun không liên quan.'),
    ],
    'Bình nước có vạch chia, uống hết một bình là biết chính xác mình đã uống bao nhiêu.',
    None))

NEW.append(P(2, 'medium', 'sua_do_nhe', 'scissors_cut_fabric_pattern', 'lan',
    'Tôi tự may váy cho cháu, cần cắt vải theo đường phấn đã vẽ. Món nào cắt vải men theo đường được chính xác?',
    'keo_nho', [
        ('dao_roc_giay', 'Dao rọc giấy cắt carton thì sắc, cắt vải theo đường cong thì vải kéo tưa.'),
        ('keo_dan_giay', 'Keo dán giấy không cắt được vải.'),
        ('bang_keo_trong', 'Băng keo trong không cắt vải.'),
        ('day_thun', 'Dây thun không cắt vải.'),
        ('gang_tay_cao_su', 'Găng tay không cắt vải.'),
    ],
    'Kéo nhỏ lưỡi sắc cắt vải men theo đường phấn, chính xác từng đường cong.',
    None))

NEW.append(P(2, 'medium', 'dong_goi_do_an', 'scissors_trim_banana_leaf_wrap', 'hang',
    'Tôi gói bánh ít lá chuối, lá to phải cắt bớt cho vừa bánh, cắt cho mép lá đẹp để gói gọn. Món nào cắt lá chuối gọn gàng?',
    'keo_nho', [
        ('dao_roc_giay', 'Dao rọc giấy cắt lá được nhưng lá chuối trơn, dao trượt nguy hiểm lại không đẹp mép.'),
        ('keo_dan_giay', 'Keo dán giấy không cắt lá.'),
        ('bang_keo_trong', 'Băng keo trong không cắt lá.'),
        ('tam_bong_hai', 'Tấm bọt biển không cắt lá.'),
        ('day_thun', 'Dây thun không cắt lá.'),
    ],
    'Kéo nhỏ cắt lá chuối theo ý, mép lá đẹp, gói bánh gọn gàng.',
    None))

NEW.append(P(2, 'hard', 'sua_do_nhe', 'scissors_snip_loose_threads', 'dung',
    'Chiếc áo mới mua của tôi có vài sợi chỉ thừa lòi ra ngoài đường may, tôi muốn cắt sạch mà không cắt nhầm vào vải. Món nào cắt chính xác từng sợi chỉ?',
    'keo_nho', [
        ('dao_roc_giay', 'Dao rọc giấy lưỡi to, cắt sợi chỉ nhỏ trên vải dễ trượt đứt cả đường may.'),
        ('keo_dan_giay', 'Keo dán giấy không cắt chỉ.'),
        ('bang_keo_hai_mat', 'Băng keo hai mặt không cắt chỉ.'),
        ('day_thun', 'Dây thun không cắt chỉ.'),
        ('tam_bong_hai', 'Tấm bọt biển không cắt chỉ.'),
    ],
    'Kéo nhỏ mũi nhọn, đưa đúng đầu sợi chỉ mà cắt, không đụng vào vải.',
    None))

# ============ TIER 3 (18 câu: easy 2, medium 8, hard 8) ============

NEW.append(P(3, 'easy', 'sua_do_nhe', 'screwdriver_tighten_door_hinge', 'duc',
    'Cái cửa phòng tôi kêu cót két mỗi lần mở, nhìn bản lề thì ốc lỏng mấy con. Cho tôi món siết ốc lại cho cửa im lặng.',
    'tua_vit', [
        ('bua_nho', 'Búa nhỏ đóng đinh thì được, siết ốc là làm sứt đầu ốc.'),
        ('keo_dan_giay', 'Keo dán giấy không siết được ốc.'),
        ('dao_roc_giay', 'Dao rọc giấy không siết ốc.'),
        ('day_thun', 'Dây thun không siết ốc.'),
        ('keo_nho', 'Kéo nhỏ không siết ốc.'),
    ],
    'Tua vít đúng đầu ốc, siết lại vài vòng là cửa hết kêu, mở êm ru.',
    None))

NEW.append(P(3, 'easy', 'sua_do_nhe', 'screwdriver_open_toy_battery_lid', 'minh',
    'Chiếc máy bay đồ chơi của em hết pin, nắp lưng bịt bằng mấy con ốc nhỏ xíu. Cho em món mở ốc ra thay pin bà ơi.',
    'tua_vit', [
        ('bua_nho', 'Búa nhỏ gõ thì ốc không ra mà đồ chơi còn nứt.'),
        ('dao_roc_giay', 'Dao rọc giấy không mở được ốc.'),
        ('keo_dan_giay', 'Keo dán giấy không mở ốc.'),
        ('day_thun', 'Dây thun không mở ốc.'),
        ('bang_keo_hai_mat', 'Băng keo hai mặt không mở ốc.'),
    ],
    'Tua vít mũi nhỏ đúng cỡ ốc đồ chơi, mở nắp thay pin nhẹ nhàng.',
    None))

NEW.append(P(3, 'medium', 'sua_do_nhe', 'screwdriver_assemble_flat_pack', 'khoi',
    'Tôi vừa mua tủ quần áo tháo lắp, hộp kèm theo túi ốc với lục giác. Cần món vặn ốc lắp tủ cho chắc, tay không mỏi.',
    'tua_vit', [
        ('bua_nho', 'Búa nhỏ gõ được nẹp gỗ, vặn ốc thì không được.'),
        ('thuong_day', 'Thước dây đo kích thước, không vặn ốc.'),
        ('keo_dan_giay', 'Keo dán giấy tạm được mảnh gỗ, khung tủ thì không chắc.'),
        ('dao_roc_giay', 'Dao rọc giấy không lắp tủ.'),
        ('gang_tay_cao_su', 'Găng tay không vặn ốc.'),
    ],
    'Tua vít vặn từng con ốc cho khít, tủ lắp xong chắc chắn, đứng vững.',
    None))

NEW.append(P(3, 'hard', 'sua_do_nhe', 'screwdriver_fix_glasses_hinge', 'sau',
    'Cái kính lão của tôi bản lề lỏng, kính cứ xệ xuống nhìn mờ mắt. Ốc nhỏ như hạt cát, cần món siết lại cho kính ngồi chắc trên mặt.',
    'tua_vit', [
        ('bua_nho', 'Búa nhỏ thô quá, gõ vào kính là nứt gọng.'),
        ('keo_dan_giay', 'Keo dán giấy dán được nhưng bản lề cứng luôn, kính không gập lên được.'),
        ('dao_roc_giay', 'Dao rọc giấy không siết được ốc nhỏ.'),
        ('keo_nho', 'Kéo nhỏ không siết ốc.'),
        ('day_thun', 'Dây thun buộc tạm được nhưng đeo lên mặt thì kỳ lắm.'),
    ],
    'Tua vít mũi nhỏ siết được con ốc bản lề kính, kính ngồi chắc, gập gọn như cũ.',
    None))

NEW.append(P(3, 'medium', 'sua_do_nhe', 'tape_measure_curtain_window_width', 'lan',
    'Tôi muốn may bộ rèm cho khung cửa sổ, phải đo chính xác bề ngang để cắt vải, đo lệch là rèm hụt. Món nào đo cho chuẩn?',
    'thuong_day', [
        ('tua_vit', 'Tua vít không đo được.'),
        ('bua_nho', 'Búa nhỏ không đo được.'),
        ('keo_dan_giay', 'Keo dán giấy không đo được.'),
        ('dao_roc_giay', 'Dao rọc giấy không đo được.'),
        ('day_thun', 'Dây thun giãn co, đo được nhưng độ dài không chuẩn.'),
    ],
    'Thước dây kéo ngang khung cửa, vạch in rõ, đo bề ngang chính xác từng phân.',
    None))

NEW.append(P(3, 'medium', 'sinh_hoat_phong_chung', 'tape_measure_fridge_slot_space', 'tu',
    'Tôi định mua tủ lạnh mới, khoảng trống giữa bếp và tủ bếp chỉ hẹp. Phải đo chính xác chỗ đặt cho chắc, mua nhầm cỡ là vất vả. Món nào đo được?',
    'thuong_day', [
        ('tua_vit', 'Tua vít không đo được.'),
        ('bua_nho', 'Búa nhỏ không đo được.'),
        ('dao_roc_giay', 'Dao rọc giấy không đo được.'),
        ('keo_nho', 'Kéo nhỏ không đo được.'),
        ('bang_keo_trong', 'Băng keo trong không đo được.'),
    ],
    'Thước dây đo dài được vài mét, đo chỗ trống bếp chính xác, mua tủ đúng cỡ.',
    None))

NEW.append(P(3, 'hard', 'di_lam', 'tape_measure_clothes_rack_height', 'hoa',
    'Tôi định tự làm giàn phơi đồ ngoài ban công, muốn phơi chăn gối mà không quét đất, nhưng cao quá thì với không tới. Món nào giúp tôi tính đúng độ cao giàn?',
    'thuong_day', [
        ('tua_vit', 'Tua vít vặn ốc giàn được, không đo được độ cao.'),
        ('bua_nho', 'Búa nhỏ đóng giàn được, không đo được.'),
        ('keo_dan_giay', 'Keo dán giấy không đo được.'),
        ('day_thun', 'Dây thun co giãn, đo độ cao thì sai số.'),
        ('tam_bong_hai', 'Tấm bọt biển không đo được.'),
    ],
    'Thước dây đo từ sàn lên trần chính xác, tính độ cao giàn phơi vừa phơi chăn vừa với tới.',
    None))

NEW.append(P(3, 'medium', 'sinh_hoat_phong_chung', 'lighter_light_gas_stove_sparker_broken', 'hang',
    'Bếp gas nhà tôi kim đánh lửa hỏng, vặn gas ra xì xì mà không có tia lửa. Cần món châm lửa bật bếp lên nấu cơm tối.',
    'hop_quet', [
        ('nen', 'Nến phải mồi lửa từ chỗ khác, châm bếp ga thì lửa quẹt gọn hơn.'),
        ('bua_nho', 'Búa nhỏ không tạo ra lửa.'),
        ('tua_vit', 'Tua vít không tạo ra lửa.'),
        ('dao_roc_giay', 'Dao rọc giấy không tạo ra lửa.'),
        ('binh_xit_da_nang', 'Bình xịt đa năng phun nước, không châm lửa được.'),
    ],
    'Hộp quẹt bật lửa châm ngọn bếp ga, bếp lên lửa ngay, nấu cơm tối được.',
    None))

NEW.append(P(3, 'hard', 'bao_quan_do', 'lighter_seal_rope_end_fraying', 'ba',
    'Tôi buộc dây dù cho mái hiên, đầu dây cứ tưa ra từng sợi, lọt qua nút thắt. Cần món hơ đầu dây cho chảy dính lại, không tưa nữa.',
    'hop_quet', [
        ('nen', 'Nến lửa nhỏ và rung, hơ đầu dây dù không đủ nóng đều.'),
        ('bua_nho', 'Búa nhỏ không hơ được dây.'),
        ('tua_vit', 'Tua vít không hơ được dây.'),
        ('dao_roc_giay', 'Dao rọc giấy cắt lại được nhưng đầu dây vẫn tưa tiếp.'),
        ('keo_dan_giay', 'Keo dán giấy dán tạm được nhưng ra nắng mưa là bong.'),
    ],
    'Hộp quẹt lửa chỉnh được ngọn lửa nhỏ, hơ đều đầu dây dù cho chảy dính, không tưa.',
    None))

NEW.append(P(3, 'hard', 'mat_dien', 'lighter_light_oil_lamp_outage', 'sau',
    'Mưa bão tối qua, điện cắt từ chiều tới giờ chưa có. Nhà tôi còn cái đèn dầu cũ của ba tôi để lại, muốn thắp lên cho có ánh sáng đọc báo.',
    'hop_quet', [
        ('nen', 'Nến tự cháy được nhưng không châm được ngọn đèn dầu, lửa quẹt mới châm được vào tim.'),
        ('bua_nho', 'Búa nhỏ không thắp đèn được.'),
        ('den_pin', 'Đèn pin pin nhà tôi yếu rồi, chiếu được một lúc lại lụt.'),
        ('den_doi_dau', 'Đèn đội đầu cũng ăn pin, đang bão không có pin mới mà thay.'),
        ('pin_tieu', 'Pin tiểu không thắp được đèn dầu.'),
    ],
    'Hộp quẹt châm tim đèn dầu, đèn lên ngọn vàng ấm, đọc báo thoải mái cả buổi bão.',
    None))

NEW.append(P(3, 'medium', 'sinh_hoat_phong_chung', 'spray_bottle_mist_houseplants', 'yen',
    'Chậu trầu bà với lưỡi hổ của tôi lá hay bụi và khô cạnh. Tôi muốn món xịt sương nhẹ lên lá cho cây tươi, không tạt nước ướt cả sàn.',
    'binh_xit_da_nang', [
        ('binh_nuoc', 'Bình nước đổ uống được, xịt sương lên lá thì không được.'),
        ('tam_bong_hai', 'Tấm bọt biển lau lá được từng cái, không phun sương đều được.'),
        ('khan_uot', 'Khăn ướt lau lá được nhưng cây nhiều lá thì lau cả buổi.'),
        ('gang_tay_cao_su', 'Găng tay không xịt nước cho cây.'),
        ('day_thun', 'Dây thun không xịt được.'),
    ],
    'Bình xịt đa năng vặn đầu cho tia sương mịn, phun đều lên lá cây, cây tươi lá bóng.',
    None))

NEW.append(P(3, 'medium', 'bao_quan_do', 'spray_bottle_dampen_clothes_ironing', 'dung',
    'Quần áo cotton nhà tôi sau khi giặt hay cứng, phải ủi với nước cho mềm phẳng. Cần món phun nước đều lên vải trước khi ủi.',
    'binh_xit_da_nang', [
        ('binh_nuoc', 'Bình nước uống không phun sương được.'),
        ('khan_uot', 'Khăn ướt chà lên vải thì ẩm không đều, còn để lại cặn.'),
        ('tam_bong_hai', 'Tấm bọt biển thấm nước đập lên vải được nhưng ẩm không đều.'),
        ('gang_tay_cao_su', 'Găng tay không phun nước.'),
        ('tui_zip', 'Túi zip không phun nước.'),
    ],
    'Bình xịt đa năng phun nước mịn đều lên vải, ủi thẳng đẹp, không lo cháy vải khô.',
    None))

NEW.append(P(3, 'hard', 'dong_goi_do_an', 'spray_bottle_oil_baking_mold', 'hang',
    'Tôi hay nướng bánh bằng khuôn hoa, bánh dính khuôn là nát mất hình. Cần món phun dầu mỏng đều lòng khuôn trước khi đổ bột.',
    'binh_xit_da_nang', [
        ('binh_nuoc', 'Bình nước không phun được dầu.'),
        ('tam_bong_hai', 'Tấm bọt biển thấm dầu quét được nhưng lớp dầu dày không đều, bánh vẫn dính.'),
        ('khan_uot', 'Khăn ướt có sẵn nước, quét dầu được nhưng lớp dầu loang không đều.'),
        ('tui_zip', 'Túi zip không phun dầu.'),
        ('dao_roc_giay', 'Dao rọc giấy không giúp gì.'),
    ],
    'Bình xịt đa năng phun dầu thành lớp sương mỏng đều khắp lòng khuôn, bánh ra trọn hình.',
    None))

NEW.append(P(3, 'medium', 'mat_dien', 'candle_dinner_light_power_outage', 'nam',
    'Tối nay cúp điện đột ngột, nhà tôi đang dọn cơm. Cần món thắp sáng bàn ăn cho cả nhà vẫn ăn được trong ánh sáng ấm.',
    'nen', [
        ('den_pin', 'Đèn pin phải có người cầm hoặc dựng, ánh sáng trắng lạnh, không ấm áp bằng ngọn nến.'),
        ('den_doi_dau', 'Đèn đội đầu đội lên đầu người này, cả bàn không ai được chiếu.'),
        ('pin_tieu', 'Pin tiểu không tự phát sáng.'),
        ('hop_quet', 'Hộp quẹt tạo lửa nhưng không duy trì ánh sáng.'),
        ('bua_nho', 'Búa nhỏ không phát sáng.'),
    ],
    'Nến thắp giữa bàn, ánh sáng vàng ấm, cả nhà vừa ăn cơm vừa chuyện trò.',
    None))

NEW.append(P(3, 'hard', 'sinh_hoat_phong_chung', 'candle_bedside_kid_afraid_dark', 'lan',
    'Cháu tôi mới về nhà bà ngủ, đêm nào cũng sợ tối khóc. Đèn pin cầm tay thì nó cầm một hồi lại ngủ quên tắt, sáng ra hết pin. Cần món ánh sáng dịu để qua đêm.',
    'nen', [
        ('den_pin', 'Đèn pin sáng gắt và cần người cầm, cháu ngủ quên là phòng tối thui.'),
        ('den_doi_dau', 'Đèn đội đầu đội trên đầu mới sáng, đặt xuống là tắt.'),
        ('pin_tieu', 'Pin tiểu không phải đèn.'),
        ('hop_quet', 'Hộp quẹt không phải đèn.'),
        ('tui_giu_nhiet', 'Túi giữ nhiệt không phát sáng.'),
    ],
    'Nến đặt trên kệ cao, ngọn lửa dịu cả đêm, cháu ngủ yên không sợ tối nữa.',
    None))

NEW.append(P(3, 'hard', 'sinh_hoat_phong_chung', 'candle_altar_evening_offering', 'tu',
    'Nhà tôi có bàn thờ gia tiên, tối nào tôi cũng thắp nén nhang với ánh sáng nhỏ cho ấm cúng. Cần món ánh sáng đặt yên trên bàn thờ cháy được lâu.',
    'nen', [
        ('den_pin', 'Đèn pin ánh sáng trắng lạnh, đặt bàn thờ thì không trang nghiêm.'),
        ('den_doi_dau', 'Đèn đội đầu là đồ làm việc, không đặt lên bàn thờ được.'),
        ('pin_tieu', 'Pin tiểu không phải đèn.'),
        ('hop_quet', 'Hộp quẹt tạo lửa nhưng cháy không lâu.'),
        ('bua_nho', 'Búa nhỏ không phát sáng.'),
    ],
    'Nến ngọn lửa vàng ấm, đặt yên trên bàn thờ, cháy đều cả buổi tối.',
    None))

NEW.append(P(3, 'medium', 'sua_do_nhe', 'hammer_tack_nail_hang_calendar', 'phuc',
    'Tôi mua cuốn lịch bốc mới, muốn đóng cái đinh nhỏ lên cột gỗ để treo. Món nào gõ đinh cho chắc mà không làm nứt cột?',
    'bua_nho', [
        ('tua_vit', 'Tua vít vặn ốc, không đóng được đinh.'),
        ('dao_roc_giay', 'Dao rọc giấy không đóng được đinh.'),
        ('keo_dan_giay', 'Keo dán giấy dán lịch lên cột được nhưng gỡ là bóc cả sơn.'),
        ('day_thun', 'Dây thun không đóng được đinh.'),
        ('bang_keo_hai_mat', 'Băng keo hai mặt dán tạm được, lịch dày một thời gian là rơi.'),
    ],
    'Búa nhỏ gõ đinh vừa sức, treo lịch chắc chắn, cột gỗ không nứt.',
    None))

NEW.append(P(3, 'hard', 'sua_do_nhe', 'hammer_seat_loose_axe_handle', 'duc',
    'Cái búa đập đinh của tôi cán lỏng, đập mấy cái là đầu búa chệch ra, sợ văng vào chân. Không muốn mua mới, có món nào làm cho cán đầu búa chặt lại không?',
    'bua_nho', [
        ('tua_vit', 'Tua vít không có ốc để vặn trên cán búa.'),
        ('keo_dan_giay', 'Keo dán giấy dán tạm được nhưng đập mạnh vài cái là đầu búa vẫn văng.'),
        ('dao_roc_giay', 'Dao rọc giấy không giúp cán búa.'),
        ('day_thun', 'Dây thun quấn tạm được nhưng đập mạnh là tuột, nguy hiểm.'),
        ('bang_keo_hai_mat', 'Băng keo hai mặt không chịu nổi lực đập.'),
    ],
    'Búa nhỏ gõ nhẹ vào đầu cán, mộng gỗ chặt lại như mới, đập cả ngày không văng.',
    None))

# ============ GỘP VÀO FILE ============

def main():
    # Kiểm tra tier của choices
    items = json.load(open('assets/data/items.json'))['items']
    tier_of = {i['id']: i['tier'] for i in items}
    for p in NEW:
        for c in p['choices']:
            assert tier_of[c] <= p['tier'], f"{p['intentKey']}: {c} tier {tier_of[c]} > {p['tier']}"
        assert len(p['choices']) == 6 and len(set(p['choices'])) == 6
        assert len(p['wrongExplanations']) == 5

    # intentKey duy nhất so với kho cũ
    old_keys = set()
    files = sorted(glob.glob('assets/data/puzzles_*.json'))
    for f in files:
        for p in json.load(open(f))['puzzles']:
            old_keys.add(p['intentKey'])
    for p in NEW:
        assert p['intentKey'] not in old_keys, f"trung intentKey: {p['intentKey']}"

    # Phân theo file, id nối tiếp từ max hiện có
    import re
    by_file = {}
    for f in files:
        d = json.load(open(f))
        tier, diff = d['puzzles'][0]['tier'], d['puzzles'][0]['difficulty']
        nums = [int(re.search(r'(\d+)$', p['id']).group(1)) for p in d['puzzles']]
        by_file[(tier, diff)] = [f, d, max(nums)]

    rnd = random.Random(42)
    for p in NEW:
        key = (p['tier'], p['difficulty'])
        f, d, n = by_file[key]
        n += 1
        p['id'] = f"t{p['tier']}{'e' if p['difficulty']=='easy' else 'm' if p['difficulty']=='medium' else 'h'}{n:03d}"
        rnd.shuffle(p['choices'])
        d['puzzles'].append(p)
        by_file[key] = [f, d, n]

    for tier, diff in sorted(by_file):
        f, d, _ = by_file[(tier, diff)]
        with open(f, 'w', encoding='utf-8') as fh:
            json.dump(d, fh, ensure_ascii=False, indent=2)
            fh.write('\n')
        print(f, len(d['puzzles']))

    print('tong cau moi:', len(NEW))

if __name__ == '__main__':
    main()
