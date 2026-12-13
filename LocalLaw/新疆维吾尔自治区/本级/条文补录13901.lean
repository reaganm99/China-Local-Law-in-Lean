import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第五十二条（节选）　常务委员会对地方性法规、自治条例和单行条例的解释与地方性法规、自治条例和单行条例具有同等效力。
指定主体实际经办的核对
-/
def check_a43a4efdddf9_52 : Rule :=
  ⟨"常务委员会", "常务委员会", "对地方性法规、自治条例和单行条例的解释与地方性法规、自治条例和单行条例具有同等效力", .routine⟩
theorem rule_a43a4efdddf9_52 (e : Evidence) :
    completed check_a43a4efdddf9_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_a43a4efdddf9_52.scope = .yes ∧
    e.identity check_a43a4efdddf9_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a43a4efdddf9_52.office check_a43a4efdddf9_52.task = .yes ∧
    e.recorded check_a43a4efdddf9_52.office check_a43a4efdddf9_52.task = .yes ∧ routeCheck check_a43a4efdddf9_52.route e = .yes :=
  completed_iff check_a43a4efdddf9_52 e
example : tests check_a43a4efdddf9_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
