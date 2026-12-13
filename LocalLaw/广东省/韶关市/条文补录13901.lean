import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第十五条（节选）　市、县（市、区）人民政府编制红色资源保护规划，并与国土空间、文物保护、历史建筑保护、乡村振兴、旅游发展等规划相衔接。
指定主体实际经办的核对
-/
def check_6ed8869a1378_15 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "编制红色资源保护规划，并与国土空间、文物保护、历史建筑保护、乡村振兴、旅游发展等规划相衔接", .routine⟩
theorem rule_6ed8869a1378_15 (e : Evidence) :
    completed check_6ed8869a1378_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ed8869a1378_15.scope = .yes ∧
    e.identity check_6ed8869a1378_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ed8869a1378_15.office check_6ed8869a1378_15.task = .yes ∧
    e.recorded check_6ed8869a1378_15.office check_6ed8869a1378_15.task = .yes ∧ routeCheck check_6ed8869a1378_15.route e = .yes :=
  completed_iff check_6ed8869a1378_15 e
example : tests check_6ed8869a1378_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
