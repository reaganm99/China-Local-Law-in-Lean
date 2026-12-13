import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二十五条（节选）　区城市管理部门会同街道办事处和相关单位按照设置导则科学设置公共场所非机动车停放区，并加强对非机动车停放的管理。
指定主体共同办理的核对
-/
def check_222aa06450e5_25 : Rule :=
  ⟨"区城市管理部门", "区城市管理部门", "会同街道办事处和相关单位按照设置导则科学设置公共场所非机动车停放区，并加强对非机动车停放的管理", .coordination⟩
theorem rule_222aa06450e5_25 (e : Evidence) :
    completed check_222aa06450e5_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_222aa06450e5_25.scope = .yes ∧
    e.identity check_222aa06450e5_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_222aa06450e5_25.office check_222aa06450e5_25.task = .yes ∧
    e.recorded check_222aa06450e5_25.office check_222aa06450e5_25.task = .yes ∧ routeCheck check_222aa06450e5_25.route e = .yes :=
  completed_iff check_222aa06450e5_25 e
example : tests check_222aa06450e5_25 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
