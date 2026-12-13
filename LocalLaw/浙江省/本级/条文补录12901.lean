import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第二条（节选）　凡在本省行政区域内从事蚕品种选育，蚕种生产、经营、管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_ea62e8493e30_2 : Rule :=
  ⟨.area, "凡在本省行政区域内", "从事蚕品种选育，蚕种生产、经营、管理等活动"⟩
theorem rule_ea62e8493e30_2 (e : Evidence) :
    route check_ea62e8493e30_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ea62e8493e30_2 e = .yes ∧
      e.matter check_ea62e8493e30_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ea62e8493e30_2 e
example : tests check_ea62e8493e30_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
