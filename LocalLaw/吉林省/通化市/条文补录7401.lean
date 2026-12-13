import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十六条（节选）　市、县（市、区）人民政府按照有关规定对有突出贡献的人才给予表彰和奖励。
明列依据与办理记录核对
-/
def check_34d62b761880_36 : Rule :=
  ⟨"市、县（市、区）人民政府", .record, .rule, "按照有关规定", "对有突出贡献的人才给予表彰和奖励"⟩
theorem rule_34d62b761880_36 (e : Evidence) :
    review check_34d62b761880_36 e = .matched ↔ confirmed check_34d62b761880_36 e :=
  matched_iff check_34d62b761880_36 e
example : tests check_34d62b761880_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
