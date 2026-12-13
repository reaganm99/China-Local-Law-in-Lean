import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门对文明行为促进工作中表现突出的组织和个人，按照有关规定给予表彰、奖励，
明列依据与办理记录核对
-/
def check_ab5c970de08e_21 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门对文明行为促进工作中表现突出的组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_ab5c970de08e_21 (e : Evidence) :
    review check_ab5c970de08e_21 e = .matched ↔ confirmed check_ab5c970de08e_21 e :=
  matched_iff check_ab5c970de08e_21 e
example : tests check_ab5c970de08e_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
