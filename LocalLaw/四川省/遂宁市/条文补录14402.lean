import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第四十二条（节选）　环境保护主管部门对废旧电池的收集、储存、利用和处置进行监督。
指定主体实际经办的核对
-/
def check_7a4e2b8569ae_42 : Rule :=
  ⟨"环境保护主管部门", "环境保护主管部门", "对废旧电池的收集、储存、利用和处置进行监督", .routine⟩
theorem rule_7a4e2b8569ae_42 (e : Evidence) :
    completed check_7a4e2b8569ae_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_7a4e2b8569ae_42.scope = .yes ∧
    e.identity check_7a4e2b8569ae_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7a4e2b8569ae_42.office check_7a4e2b8569ae_42.task = .yes ∧
    e.recorded check_7a4e2b8569ae_42.office check_7a4e2b8569ae_42.task = .yes ∧ routeCheck check_7a4e2b8569ae_42.route e = .yes :=
  completed_iff check_7a4e2b8569ae_42 e
example : tests check_7a4e2b8569ae_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
