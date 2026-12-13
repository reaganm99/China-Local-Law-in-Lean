import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规，适用本条例。
机关边界与适用事项比对
-/
def check_9a8ce6c14dde_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改和废止地方性法规"⟩
theorem rule_9a8ce6c14dde_2 (e : Evidence) :
    route check_9a8ce6c14dde_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9a8ce6c14dde_2 e = .yes ∧
      e.matter check_9a8ce6c14dde_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9a8ce6c14dde_2 e
example : tests check_9a8ce6c14dde_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第二条（节选）　本市行政区域内的养犬行为及其监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_aa6199ec458d_2 : Rule :=
  ⟨.area, "本市行政区域内的", "养犬行为及其监督管理活动"⟩
theorem rule_aa6199ec458d_2 (e : Evidence) :
    route check_aa6199ec458d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_aa6199ec458d_2 e = .yes ∧
      e.matter check_aa6199ec458d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_aa6199ec458d_2 e
example : tests check_aa6199ec458d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
