import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会制定的地方性法规在本市行政区域内具有法律效力。
指定主体实际经办的核对
-/
def check_97292c2c5e99_69 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的地方性法规在本市行政区域内具有法律效力", .routine⟩
theorem rule_97292c2c5e99_69 (e : Evidence) :
    completed check_97292c2c5e99_69 e = true ↔ e.sameMatter = true ∧ e.conditions check_97292c2c5e99_69.scope = .yes ∧
    e.identity check_97292c2c5e99_69.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97292c2c5e99_69.office check_97292c2c5e99_69.task = .yes ∧
    e.recorded check_97292c2c5e99_69.office check_97292c2c5e99_69.task = .yes ∧ routeCheck check_97292c2c5e99_69.route e = .yes :=
  completed_iff check_97292c2c5e99_69 e
example : tests check_97292c2c5e99_69 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
