import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第十九条（节选）　市人民代表大会常务委员会法制工作机构按照常务委员会的要求，督促立法规划和年度立法计划的落实。
明列依据与办理记录核对
-/
def check_6a796ffe9ec2_19 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", .record, .requirement, "按照常务委员会的要求", "督促立法规划和年度立法计划的落实"⟩
theorem rule_6a796ffe9ec2_19 (e : Evidence) :
    review check_6a796ffe9ec2_19 e = .matched ↔ confirmed check_6a796ffe9ec2_19 e :=
  matched_iff check_6a796ffe9ec2_19 e
example : tests check_6a796ffe9ec2_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
