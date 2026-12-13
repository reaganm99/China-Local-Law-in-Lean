import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第五条（节选）　台州市水行政主管部门负责水资源统一监督管理，合理配置水资源，制定水量分配方案和年度水量调度计划。
指定主体实际经办的核对
-/
def check_b34c6488b7fd_5 : Rule :=
  ⟨"台州市水行政主管部门", "台州市水行政主管部门", "负责水资源统一监督管理，合理配置水资源，制定水量分配方案和年度水量调度计划", .routine⟩
theorem rule_b34c6488b7fd_5 (e : Evidence) :
    completed check_b34c6488b7fd_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b34c6488b7fd_5.scope = .yes ∧
    e.identity check_b34c6488b7fd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b34c6488b7fd_5.office check_b34c6488b7fd_5.task = .yes ∧
    e.recorded check_b34c6488b7fd_5.office check_b34c6488b7fd_5.task = .yes ∧ routeCheck check_b34c6488b7fd_5.route e = .yes :=
  completed_iff check_b34c6488b7fd_5 e
example : tests check_b34c6488b7fd_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
