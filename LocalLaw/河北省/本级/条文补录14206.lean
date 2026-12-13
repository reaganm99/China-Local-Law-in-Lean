import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《河北省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164e9b3f91d099e
原文节选
第八条（节选）　本办法由河北省人民代表大会常务委员会负责解释，自公布之日起施行。
指定主体实际经办的核对
-/
def check_c8db9eda92ee_8 : Rule :=
  ⟨"本办法由", "河北省人民代表大会常务委员会", "负责解释，自公布之日起施行", .routine⟩
theorem rule_c8db9eda92ee_8 (e : Evidence) :
    completed check_c8db9eda92ee_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_c8db9eda92ee_8.scope = .yes ∧
    e.identity check_c8db9eda92ee_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c8db9eda92ee_8.office check_c8db9eda92ee_8.task = .yes ∧
    e.recorded check_c8db9eda92ee_8.office check_c8db9eda92ee_8.task = .yes ∧ routeCheck check_c8db9eda92ee_8.route e = .yes :=
  completed_iff check_c8db9eda92ee_8 e
example : tests check_c8db9eda92ee_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
