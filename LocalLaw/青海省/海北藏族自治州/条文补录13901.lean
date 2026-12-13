import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第五条（节选）　州、县人民政府生态环境主管部门对本行政区域的生态环境保护与修复工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_5f7d6001e15f_5 : Rule :=
  ⟨"州、县人民政府生态环境主管部门", "州、县人民政府生态环境主管部门", "对本行政区域的生态环境保护与修复工作实施统一监督管理", .routine⟩
theorem rule_5f7d6001e15f_5 (e : Evidence) :
    completed check_5f7d6001e15f_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5f7d6001e15f_5.scope = .yes ∧
    e.identity check_5f7d6001e15f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5f7d6001e15f_5.office check_5f7d6001e15f_5.task = .yes ∧
    e.recorded check_5f7d6001e15f_5.office check_5f7d6001e15f_5.task = .yes ∧ routeCheck check_5f7d6001e15f_5.route e = .yes :=
  completed_iff check_5f7d6001e15f_5 e
example : tests check_5f7d6001e15f_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
