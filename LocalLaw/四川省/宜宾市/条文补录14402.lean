import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第五条（节选）　市、县级精神文明建设工作指导机构统一领导本行政区域的文明行为促进工作，负责相关规划实施、指导协调、督促检查和评估通报。
指定主体实际经办的核对
-/
def check_614c6c0a2801_5 : Rule :=
  ⟨"市、县级精神文明建设工作指导机构", "市、县级精神文明建设工作指导机构", "统一领导本行政区域的文明行为促进工作，负责相关规划实施、指导协调、督促检查和评估通报", .routine⟩
theorem rule_614c6c0a2801_5 (e : Evidence) :
    completed check_614c6c0a2801_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_614c6c0a2801_5.scope = .yes ∧
    e.identity check_614c6c0a2801_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_614c6c0a2801_5.office check_614c6c0a2801_5.task = .yes ∧
    e.recorded check_614c6c0a2801_5.office check_614c6c0a2801_5.task = .yes ∧ routeCheck check_614c6c0a2801_5.route e = .yes :=
  completed_iff check_614c6c0a2801_5 e
example : tests check_614c6c0a2801_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
