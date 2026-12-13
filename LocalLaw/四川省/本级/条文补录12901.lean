import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第四条（节选）　本省行政区域内开展本条例第三条规定的司法鉴定活动及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_7268988f6dfc_4 : Rule :=
  ⟨.area, "本省行政区域内", "开展本条例第三条规定的司法鉴定活动及其监督管理"⟩
theorem rule_7268988f6dfc_4 (e : Evidence) :
    route check_7268988f6dfc_4 e = .matches ↔ e.sameVersion = true ∧ gate check_7268988f6dfc_4 e = .yes ∧
      e.matter check_7268988f6dfc_4.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7268988f6dfc_4 e
example : tests check_7268988f6dfc_4 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
