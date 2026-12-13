import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第五十六条（节选）　拒不缴纳残疾人就业保障金、滞纳金的，由财政部门依法申请人民法院强制征缴。
指定主体实际经办的核对
-/
def check_017a46b6a220_56 : Rule :=
  ⟨"拒不缴纳残疾人就业保障金、滞纳金的，由", "财政部门", "依法申请人民法院强制征缴", .routine⟩
theorem rule_017a46b6a220_56 (e : Evidence) :
    completed check_017a46b6a220_56 e = true ↔ e.sameMatter = true ∧ e.conditions check_017a46b6a220_56.scope = .yes ∧
    e.identity check_017a46b6a220_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_017a46b6a220_56.office check_017a46b6a220_56.task = .yes ∧
    e.recorded check_017a46b6a220_56.office check_017a46b6a220_56.task = .yes ∧ routeCheck check_017a46b6a220_56.route e = .yes :=
  completed_iff check_017a46b6a220_56 e
example : tests check_017a46b6a220_56 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
