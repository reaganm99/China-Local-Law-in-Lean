import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三十四条（节选）　扬尘污染防治行业主管部门在各自职责范围内制定有关行业扬尘污染治理标准和规范并向社会公布，监督管理有关行业的单位和个人落实扬尘污染防治责任及措施。
指定主体实际经办的核对
-/
def check_0246cfbb068a_34 : Rule :=
  ⟨"扬尘污染防治行业主管部门", "扬尘污染防治行业主管部门", "在各自职责范围内制定有关行业扬尘污染治理标准和规范并向社会公布，监督管理有关行业的单位和个人落实扬尘污染防治责任及措施", .routine⟩
theorem rule_0246cfbb068a_34 (e : Evidence) :
    completed check_0246cfbb068a_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_0246cfbb068a_34.scope = .yes ∧
    e.identity check_0246cfbb068a_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0246cfbb068a_34.office check_0246cfbb068a_34.task = .yes ∧
    e.recorded check_0246cfbb068a_34.office check_0246cfbb068a_34.task = .yes ∧ routeCheck check_0246cfbb068a_34.route e = .yes :=
  completed_iff check_0246cfbb068a_34 e
example : tests check_0246cfbb068a_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
