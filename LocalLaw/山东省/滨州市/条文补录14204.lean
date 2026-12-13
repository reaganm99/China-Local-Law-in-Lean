import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第十三条（节选）　建设单位组织城区道路勘察、设计、施工、监理等参建单位进行竣工验收。
指定主体实际经办的核对
-/
def check_ab4a4b09ee0a_13 : Rule :=
  ⟨"建设单位", "建设单位", "组织城区道路勘察、设计、施工、监理等参建单位进行竣工验收", .routine⟩
theorem rule_ab4a4b09ee0a_13 (e : Evidence) :
    completed check_ab4a4b09ee0a_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_ab4a4b09ee0a_13.scope = .yes ∧
    e.identity check_ab4a4b09ee0a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ab4a4b09ee0a_13.office check_ab4a4b09ee0a_13.task = .yes ∧
    e.recorded check_ab4a4b09ee0a_13.office check_ab4a4b09ee0a_13.task = .yes ∧ routeCheck check_ab4a4b09ee0a_13.route e = .yes :=
  completed_iff check_ab4a4b09ee0a_13 e
example : tests check_ab4a4b09ee0a_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
