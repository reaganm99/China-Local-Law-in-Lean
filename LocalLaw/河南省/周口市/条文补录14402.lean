import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第三十一条（节选）　市、县（市、区）精神文明建设指导委员会建立文明行为促进工作联席会议制度，研究、制定文明行为促进工作相关规定，明确任务分工，协调解决有关重大问题。
指定主体实际经办的核对
-/
def check_eb4b1286092b_31 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会", "市、县（市、区）精神文明建设指导委员会", "建立文明行为促进工作联席会议制度，研究、制定文明行为促进工作相关规定，明确任务分工，协调解决有关重大问题", .routine⟩
theorem rule_eb4b1286092b_31 (e : Evidence) :
    completed check_eb4b1286092b_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb4b1286092b_31.scope = .yes ∧
    e.identity check_eb4b1286092b_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb4b1286092b_31.office check_eb4b1286092b_31.task = .yes ∧
    e.recorded check_eb4b1286092b_31.office check_eb4b1286092b_31.task = .yes ∧ routeCheck check_eb4b1286092b_31.route e = .yes :=
  completed_iff check_eb4b1286092b_31 e
example : tests check_eb4b1286092b_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
