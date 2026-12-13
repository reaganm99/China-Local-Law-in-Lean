import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第四条（节选）　三都澳海域环境保护工作实行政府统一领导、分级负责、属地管理、部门依法监管和海上联合执法相结合的管理机制。
指定主体实际经办的核对
-/
def check_a22f20a4fa58_4 : Rule :=
  ⟨"三都澳海域环境保护工作实行政府", "三都澳海域环境保护工作实行政府", "统一领导、分级负责、属地管理、部门依法监管和海上联合执法相结合的管理机制", .routine⟩
theorem rule_a22f20a4fa58_4 (e : Evidence) :
    completed check_a22f20a4fa58_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_a22f20a4fa58_4.scope = .yes ∧
    e.identity check_a22f20a4fa58_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a22f20a4fa58_4.office check_a22f20a4fa58_4.task = .yes ∧
    e.recorded check_a22f20a4fa58_4.office check_a22f20a4fa58_4.task = .yes ∧ routeCheck check_a22f20a4fa58_4.route e = .yes :=
  completed_iff check_a22f20a4fa58_4 e
example : tests check_a22f20a4fa58_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
