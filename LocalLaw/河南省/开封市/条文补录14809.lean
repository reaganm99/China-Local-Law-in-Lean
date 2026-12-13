import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第二条（节选）　本市行政区域内文物的保护及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_fa2ed1f8c149_2 : Rule :=
  ⟨.area, "本市行政区域内", "文物的保护及其相关活动"⟩
theorem rule_fa2ed1f8c149_2 (e : Evidence) :
    route check_fa2ed1f8c149_2 e = .matches ↔ e.sameVersion = true ∧ gate check_fa2ed1f8c149_2 e = .yes ∧
      e.matter check_fa2ed1f8c149_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fa2ed1f8c149_2 e
example : tests check_fa2ed1f8c149_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
