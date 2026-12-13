import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第五十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。
指定主体实际经办的核对
-/
def check_9a8ce6c14dde_55 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的地方性法规的解释权属于常务委员会", .routine⟩
theorem rule_9a8ce6c14dde_55 (e : Evidence) :
    completed check_9a8ce6c14dde_55 e = true ↔ e.sameMatter = true ∧ e.conditions check_9a8ce6c14dde_55.scope = .yes ∧
    e.identity check_9a8ce6c14dde_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9a8ce6c14dde_55.office check_9a8ce6c14dde_55.task = .yes ∧
    e.recorded check_9a8ce6c14dde_55.office check_9a8ce6c14dde_55.task = .yes ∧ routeCheck check_9a8ce6c14dde_55.route e = .yes :=
  completed_iff check_9a8ce6c14dde_55 e
example : tests check_9a8ce6c14dde_55 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第七十三条（节选）　市人民代表大会常务委员会开展规范性文件备案审查工作，适用《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》。
指定主体实际经办的核对
-/
def check_9a8ce6c14dde_73 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "开展规范性文件备案审查工作，适用《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》", .routine⟩
theorem rule_9a8ce6c14dde_73 (e : Evidence) :
    completed check_9a8ce6c14dde_73 e = true ↔ e.sameMatter = true ∧ e.conditions check_9a8ce6c14dde_73.scope = .yes ∧
    e.identity check_9a8ce6c14dde_73.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9a8ce6c14dde_73.office check_9a8ce6c14dde_73.task = .yes ∧
    e.recorded check_9a8ce6c14dde_73.office check_9a8ce6c14dde_73.task = .yes ∧ routeCheck check_9a8ce6c14dde_73.route e = .yes :=
  completed_iff check_9a8ce6c14dde_73 e
example : tests check_9a8ce6c14dde_73 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
