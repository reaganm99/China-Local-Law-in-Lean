import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《衡阳市城市道路挖掘施工管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf
原文节选
第一条（节选）　市人民政府住房和城乡建设、自然资源和规划、生态环境等部门按照各自工作职责，做好城市道路挖掘施工管理相关工作。
指定主体实际经办的核对
-/
def check_29b665f23472_1 : Rule :=
  ⟨"市人民政府住房和城乡建设、自然资源和规划、生态环境等部门", "市人民政府住房和城乡建设、自然资源和规划、生态环境等部门", "按照各自工作职责，做好城市道路挖掘施工管理相关工作", .routine⟩
theorem rule_29b665f23472_1 (e : Evidence) :
    completed check_29b665f23472_1 e = true ↔ e.sameMatter = true ∧ e.conditions check_29b665f23472_1.scope = .yes ∧
    e.identity check_29b665f23472_1.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_29b665f23472_1.office check_29b665f23472_1.task = .yes ∧
    e.recorded check_29b665f23472_1.office check_29b665f23472_1.task = .yes ∧ routeCheck check_29b665f23472_1.route e = .yes :=
  completed_iff check_29b665f23472_1 e
example : tests check_29b665f23472_1 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
