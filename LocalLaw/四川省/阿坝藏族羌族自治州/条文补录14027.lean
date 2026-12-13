import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第二条（节选）　自治州行政区域内的文明行为促进活动，适用本条例。
地域边界与适用事项比对
-/
def check_14bbec03dc81_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "文明行为促进活动"⟩
theorem rule_14bbec03dc81_2 (e : Evidence) :
    route check_14bbec03dc81_2 e = .matches ↔ e.sameVersion = true ∧ gate check_14bbec03dc81_2 e = .yes ∧
      e.matter check_14bbec03dc81_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_14bbec03dc81_2 e
example : tests check_14bbec03dc81_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第二条（节选）　自治州行政区域内文物的保护、监督管理、利用及相关活动适用本条例。
地域边界与适用事项比对
-/
def check_af0ef165764b_2 : Rule :=
  ⟨.area, "自治州行政区域内", "文物的保护、监督管理、利用及相关活动"⟩
theorem rule_af0ef165764b_2 (e : Evidence) :
    route check_af0ef165764b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_af0ef165764b_2 e = .yes ∧
      e.matter check_af0ef165764b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_af0ef165764b_2 e
example : tests check_af0ef165764b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
