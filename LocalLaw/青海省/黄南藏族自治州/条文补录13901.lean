import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第七条（节选）　州、县（市）人民政府生态环境部门对本行政区域内不可降解一次性塑料制品污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_1eb94c265baf_7 : Rule :=
  ⟨"州、县（市）人民政府生态环境部门", "州、县（市）人民政府生态环境部门", "对本行政区域内不可降解一次性塑料制品污染防治工作实施统一监督管理", .routine⟩
theorem rule_1eb94c265baf_7 (e : Evidence) :
    completed check_1eb94c265baf_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_1eb94c265baf_7.scope = .yes ∧
    e.identity check_1eb94c265baf_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1eb94c265baf_7.office check_1eb94c265baf_7.task = .yes ∧
    e.recorded check_1eb94c265baf_7.office check_1eb94c265baf_7.task = .yes ∧ routeCheck check_1eb94c265baf_7.route e = .yes :=
  completed_iff check_1eb94c265baf_7 e
example : tests check_1eb94c265baf_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
