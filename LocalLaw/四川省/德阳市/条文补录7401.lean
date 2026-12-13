import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第十二条（节选）　结合省人民代表大会常务委员会的立法规划，在每届第一年度制定任期内的立法规划；
明列依据与办理记录核对
-/
def check_bf0f55f0c6b3_12 : Rule :=
  ⟨"", .record, .plan, "结合省人民代表大会常务委员会的立法规划", "在每届第一年度制定任期内的立法规划"⟩
theorem rule_bf0f55f0c6b3_12 (e : Evidence) :
    review check_bf0f55f0c6b3_12 e = .matched ↔ confirmed check_bf0f55f0c6b3_12 e :=
  matched_iff check_bf0f55f0c6b3_12 e
example : tests check_bf0f55f0c6b3_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
