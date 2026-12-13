import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二条（节选）　在自治州行政区域内从事城镇供热规划、设计、建设、经营、用热及相关管理活动的单位、个人，适用本条例。
地域边界与适用事项比对
-/
def check_8b75c0677101_2 : Rule :=
  ⟨.area, "在自治州行政区域内", "从事城镇供热规划、设计、建设、经营、用热及相关管理活动的单位、个人"⟩
theorem rule_8b75c0677101_2 (e : Evidence) :
    route check_8b75c0677101_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8b75c0677101_2 e = .yes ∧
      e.matter check_8b75c0677101_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8b75c0677101_2 e
example : tests check_8b75c0677101_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
