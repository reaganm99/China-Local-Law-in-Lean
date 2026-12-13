import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第二条（节选）　本市市辖区范围内，因公共利益需要征收集体所有土地涉及房屋及其附属物补偿安置的（以下简称征地房屋补偿），适用本条例。
地域边界与适用事项比对
-/
def check_ba0a3112b7a6_2 : Rule :=
  ⟨.area, "本市市辖区范围内，", "因公共利益需要征收集体所有土地涉及房屋及其附属物补偿安置的（以下简称征地房屋补偿）"⟩
theorem rule_ba0a3112b7a6_2 (e : Evidence) :
    route check_ba0a3112b7a6_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ba0a3112b7a6_2 e = .yes ∧
      e.matter check_ba0a3112b7a6_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ba0a3112b7a6_2 e
example : tests check_ba0a3112b7a6_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
