import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第五条（节选）　市、县(区)人民政府应当根据实际情况建立民营经济促进工作协调机制，
实际情况和需要核对
-/
def check_80aaaaa7d9dc_5 : Rule :=
  ⟨"市、县(区)人民政府", .duty, .circumstance, "根据实际情况", "建立民营经济促进工作协调机制"⟩
theorem rule_80aaaaa7d9dc_5 (e : Evidence) :
    review check_80aaaaa7d9dc_5 e = .matched ↔ confirmed check_80aaaaa7d9dc_5 e :=
  matched_iff check_80aaaaa7d9dc_5 e
example : tests check_80aaaaa7d9dc_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第二十一条（节选）　对居家养老服务机构有关的行政事业性收费，按照国家和省市有关规定予以减免。
明列依据与办理记录核对
-/
def check_2adb98857260_21 : Rule :=
  ⟨"对居家养老服务机构有关的行政事业性收费，", .record, .rule, "按照国家和省市有关规定", "予以减免"⟩
theorem rule_2adb98857260_21 (e : Evidence) :
    review check_2adb98857260_21 e = .matched ↔ confirmed check_2adb98857260_21 e :=
  matched_iff check_2adb98857260_21 e
example : tests check_2adb98857260_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第三十条（节选）　对在境内外证券交易市场实现挂牌上市的科技型企业，市人民政府按规定给予奖励。
明列依据与办理记录核对
-/
def check_a3d245287a44_30 : Rule :=
  ⟨"对在境内外证券交易市场实现挂牌上市的科技型企业，市人民政府", .record, .rule, "按规定", "给予奖励"⟩
theorem rule_a3d245287a44_30 (e : Evidence) :
    review check_a3d245287a44_30 e = .matched ↔ confirmed check_a3d245287a44_30 e :=
  matched_iff check_a3d245287a44_30 e
example : tests check_a3d245287a44_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
