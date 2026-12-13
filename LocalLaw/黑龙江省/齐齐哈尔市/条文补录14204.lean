import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第六条（节选）　新增集中供热热源由热源建设单位投资建设，产权归热源建设单位所有。
指定主体实际经办的核对
-/
def check_8f69590cdc44_6 : Rule :=
  ⟨"新增集中供热热源由", "热源建设单位", "投资建设，产权归热源建设单位所有", .routine⟩
theorem rule_8f69590cdc44_6 (e : Evidence) :
    completed check_8f69590cdc44_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_8f69590cdc44_6.scope = .yes ∧
    e.identity check_8f69590cdc44_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8f69590cdc44_6.office check_8f69590cdc44_6.task = .yes ∧
    e.recorded check_8f69590cdc44_6.office check_8f69590cdc44_6.task = .yes ∧ routeCheck check_8f69590cdc44_6.route e = .yes :=
  completed_iff check_8f69590cdc44_6 e
example : tests check_8f69590cdc44_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
