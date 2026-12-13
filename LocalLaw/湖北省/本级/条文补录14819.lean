import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第七条（节选）　具体办法由省人民政府制定。
指定主体实际经办的核对
-/
def check_5516b293877e_7 : Rule :=
  ⟨"具体办法由", "省人民政府", "制定", .routine⟩
theorem rule_5516b293877e_7 (e : Evidence) :
    completed check_5516b293877e_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_5516b293877e_7.scope = .yes ∧
    e.identity check_5516b293877e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5516b293877e_7.office check_5516b293877e_7.task = .yes ∧
    e.recorded check_5516b293877e_7.office check_5516b293877e_7.task = .yes ∧ routeCheck check_5516b293877e_7.route e = .yes :=
  completed_iff check_5516b293877e_7 e
example : tests check_5516b293877e_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
