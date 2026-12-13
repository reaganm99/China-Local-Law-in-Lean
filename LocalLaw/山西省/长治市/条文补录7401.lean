import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十一条（节选）　市、县（区）人民政府相关部门、见义勇为协会应当根据需要组织专业人员为见义勇为人员及其家人提供心理咨询、情绪疏导服务。
实际情况和需要核对
-/
def check_510a1c28f8af_31 : Rule :=
  ⟨"市、县（区）人民政府相关部门、见义勇为协会", .duty, .need, "根据需要", "组织专业人员为见义勇为人员及其家人提供心理咨询、情绪疏导服务"⟩
theorem rule_510a1c28f8af_31 (e : Evidence) :
    review check_510a1c28f8af_31 e = .matched ↔ confirmed check_510a1c28f8af_31 e :=
  matched_iff check_510a1c28f8af_31 e
example : tests check_510a1c28f8af_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
