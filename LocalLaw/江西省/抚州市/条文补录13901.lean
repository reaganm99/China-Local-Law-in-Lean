import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第十八条（节选）　联席会议由市、县（区）精神文明建设工作机构定期召集。
指定主体实际经办的核对
-/
def check_fa826f46ec5b_18 : Rule :=
  ⟨"联席会议由", "市、县（区）精神文明建设工作机构", "定期召集", .routine⟩
theorem rule_fa826f46ec5b_18 (e : Evidence) :
    completed check_fa826f46ec5b_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa826f46ec5b_18.scope = .yes ∧
    e.identity check_fa826f46ec5b_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa826f46ec5b_18.office check_fa826f46ec5b_18.task = .yes ∧
    e.recorded check_fa826f46ec5b_18.office check_fa826f46ec5b_18.task = .yes ∧ routeCheck check_fa826f46ec5b_18.route e = .yes :=
  completed_iff check_fa826f46ec5b_18 e
example : tests check_fa826f46ec5b_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
