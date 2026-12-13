import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第五十八条（节选）　市人民代表大会常务委员会对地方性法规作出的解释同地方性法规具有同等效力。
指定主体实际经办的核对
-/
def check_797c8ad1598d_58 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对地方性法规作出的解释同地方性法规具有同等效力", .routine⟩
theorem rule_797c8ad1598d_58 (e : Evidence) :
    completed check_797c8ad1598d_58 e = true ↔ e.sameMatter = true ∧ e.conditions check_797c8ad1598d_58.scope = .yes ∧
    e.identity check_797c8ad1598d_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_797c8ad1598d_58.office check_797c8ad1598d_58.task = .yes ∧
    e.recorded check_797c8ad1598d_58.office check_797c8ad1598d_58.task = .yes ∧ routeCheck check_797c8ad1598d_58.route e = .yes :=
  completed_iff check_797c8ad1598d_58 e
example : tests check_797c8ad1598d_58 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第六十条（节选）　市人民代表大会常务委员会设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务。
指定主体实际经办的核对
-/
def check_797c8ad1598d_60 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务", .routine⟩
theorem rule_797c8ad1598d_60 (e : Evidence) :
    completed check_797c8ad1598d_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_797c8ad1598d_60.scope = .yes ∧
    e.identity check_797c8ad1598d_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_797c8ad1598d_60.office check_797c8ad1598d_60.task = .yes ∧
    e.recorded check_797c8ad1598d_60.office check_797c8ad1598d_60.task = .yes ∧ routeCheck check_797c8ad1598d_60.route e = .yes :=
  completed_iff check_797c8ad1598d_60 e
example : tests check_797c8ad1598d_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
