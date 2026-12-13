import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第十六条（节选）　法工委按照常务委员会的要求，督促立法规划和立法计划的落实。
明列依据与办理记录核对
-/
def check_07667c5b673a_16 : Rule :=
  ⟨"法工委", .record, .requirement, "按照常务委员会的要求", "督促立法规划和立法计划的落实"⟩
theorem rule_07667c5b673a_16 (e : Evidence) :
    review check_07667c5b673a_16 e = .matched ↔ confirmed check_07667c5b673a_16 e :=
  matched_iff check_07667c5b673a_16 e
example : tests check_07667c5b673a_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
