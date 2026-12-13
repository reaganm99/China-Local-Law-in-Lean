import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第六条（节选）　市、县（区）精神文明建设指导委员会成员单位按照职责分工做好文明行为促进工作。
明列依据与办理记录核对
-/
def check_96bf4bd3dc1d_6 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会成员单位", .record, .division, "按照职责分工", "做好文明行为促进工作"⟩
theorem rule_96bf4bd3dc1d_6 (e : Evidence) :
    review check_96bf4bd3dc1d_6 e = .matched ↔ confirmed check_96bf4bd3dc1d_6 e :=
  matched_iff check_96bf4bd3dc1d_6 e
example : tests check_96bf4bd3dc1d_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第九条（节选）　单位和个人在文明行为促进工作中作出突出贡献的，市、县（区）人民政府按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_96bf4bd3dc1d_9 : Rule :=
  ⟨"单位和个人在文明行为促进工作中作出突出贡献的，市、县（区）人民政府", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_96bf4bd3dc1d_9 (e : Evidence) :
    review check_96bf4bd3dc1d_9 e = .matched ↔ confirmed check_96bf4bd3dc1d_9 e :=
  matched_iff check_96bf4bd3dc1d_9 e
example : tests check_96bf4bd3dc1d_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
