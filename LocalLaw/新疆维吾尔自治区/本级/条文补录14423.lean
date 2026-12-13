import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第二条（节选）　本条例适用于自治区行政区域内关键信息基础设施的安全保护和监督管理工作。
地域边界与适用事项比对
-/
def check_379f0cf36cae_2 : Rule :=
  ⟨.area, "自治区行政区域内", "关键信息基础设施的安全保护和监督管理工作"⟩
theorem rule_379f0cf36cae_2 (e : Evidence) :
    route check_379f0cf36cae_2 e = .matches ↔ e.sameVersion = true ∧ gate check_379f0cf36cae_2 e = .yes ∧
      e.matter check_379f0cf36cae_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_379f0cf36cae_2 e
example : tests check_379f0cf36cae_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
