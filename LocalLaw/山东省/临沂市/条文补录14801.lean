import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第十一条（节选）　责任区或者责任人不明确的，由所在地乡镇人民政府或者街道办事处确定。
指定主体实际经办的核对
-/
def check_0321c164980a_11 : Rule :=
  ⟨"责任区或者责任人不明确的，由", "所在地乡镇人民政府或者街道办事处", "确定", .routine⟩
theorem rule_0321c164980a_11 (e : Evidence) :
    completed check_0321c164980a_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_0321c164980a_11.scope = .yes ∧
    e.identity check_0321c164980a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0321c164980a_11.office check_0321c164980a_11.task = .yes ∧
    e.recorded check_0321c164980a_11.office check_0321c164980a_11.task = .yes ∧ routeCheck check_0321c164980a_11.route e = .yes :=
  completed_iff check_0321c164980a_11 e
example : tests check_0321c164980a_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
