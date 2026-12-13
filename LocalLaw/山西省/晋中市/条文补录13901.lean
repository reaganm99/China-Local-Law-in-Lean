import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第六十三条（节选）　市人民代表大会常务委员会对地方性法规的解释，同地方性法规具有同等法律效力。
指定主体实际经办的核对
-/
def check_f3155e3327e6_63 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对地方性法规的解释，同地方性法规具有同等法律效力", .routine⟩
theorem rule_f3155e3327e6_63 (e : Evidence) :
    completed check_f3155e3327e6_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_f3155e3327e6_63.scope = .yes ∧
    e.identity check_f3155e3327e6_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f3155e3327e6_63.office check_f3155e3327e6_63.task = .yes ∧
    e.recorded check_f3155e3327e6_63.office check_f3155e3327e6_63.task = .yes ∧ routeCheck check_f3155e3327e6_63.route e = .yes :=
  completed_iff check_f3155e3327e6_63 e
example : tests check_f3155e3327e6_63 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会制定的法规的效力，高于市人民政府制定的规章。
指定主体实际经办的核对
-/
def check_f3155e3327e6_65 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的法规的效力，高于市人民政府制定的规章", .routine⟩
theorem rule_f3155e3327e6_65 (e : Evidence) :
    completed check_f3155e3327e6_65 e = true ↔ e.sameMatter = true ∧ e.conditions check_f3155e3327e6_65.scope = .yes ∧
    e.identity check_f3155e3327e6_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f3155e3327e6_65.office check_f3155e3327e6_65.task = .yes ∧
    e.recorded check_f3155e3327e6_65.office check_f3155e3327e6_65.task = .yes ∧ routeCheck check_f3155e3327e6_65.route e = .yes :=
  completed_iff check_f3155e3327e6_65 e
example : tests check_f3155e3327e6_65 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第六十七条（节选）　市人民代表大会常务委员会对备案规章的合法性、适当性进行审查。
指定主体实际经办的核对
-/
def check_f3155e3327e6_67 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对备案规章的合法性、适当性进行审查", .routine⟩
theorem rule_f3155e3327e6_67 (e : Evidence) :
    completed check_f3155e3327e6_67 e = true ↔ e.sameMatter = true ∧ e.conditions check_f3155e3327e6_67.scope = .yes ∧
    e.identity check_f3155e3327e6_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f3155e3327e6_67.office check_f3155e3327e6_67.task = .yes ∧
    e.recorded check_f3155e3327e6_67.office check_f3155e3327e6_67.task = .yes ∧ routeCheck check_f3155e3327e6_67.route e = .yes :=
  completed_iff check_f3155e3327e6_67 e
example : tests check_f3155e3327e6_67 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
