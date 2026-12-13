import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二条（节选）　在本行政区域内从事农作物种质资源收集、整理、登记、保存、交流、利用、管理和品种推广等活动，适用本条例。
地域边界与适用事项比对
-/
def check_edde271e7cee_2 : Rule :=
  ⟨.area, "在本行政区域内", "从事农作物种质资源收集、整理、登记、保存、交流、利用、管理和品种推广等活动"⟩
theorem rule_edde271e7cee_2 (e : Evidence) :
    route check_edde271e7cee_2 e = .matches ↔ e.sameVersion = true ∧ gate check_edde271e7cee_2 e = .yes ∧
      e.matter check_edde271e7cee_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_edde271e7cee_2 e
example : tests check_edde271e7cee_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
