import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第三十五条（节选）　议案的表决由常务委员会以全体组成人员的过半数通过。
指定主体实际经办的核对
-/
def check_5b9d75f7c1e4_35 : Rule :=
  ⟨"议案的表决由", "常务委员会", "以全体组成人员的过半数通过", .routine⟩
theorem rule_5b9d75f7c1e4_35 (e : Evidence) :
    completed check_5b9d75f7c1e4_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b9d75f7c1e4_35.scope = .yes ∧
    e.identity check_5b9d75f7c1e4_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b9d75f7c1e4_35.office check_5b9d75f7c1e4_35.task = .yes ∧
    e.recorded check_5b9d75f7c1e4_35.office check_5b9d75f7c1e4_35.task = .yes ∧ routeCheck check_5b9d75f7c1e4_35.route e = .yes :=
  completed_iff check_5b9d75f7c1e4_35 e
example : tests check_5b9d75f7c1e4_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
