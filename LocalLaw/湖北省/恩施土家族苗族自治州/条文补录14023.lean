import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二条（节选）　本州行政区域内传统村落、民族村寨的保护和利用适用本条例。
地域边界与适用事项比对
-/
def check_d877b82cdf5d_2 : Rule :=
  ⟨.area, "本州行政区域内", "传统村落、民族村寨的保护和利用"⟩
theorem rule_d877b82cdf5d_2 (e : Evidence) :
    route check_d877b82cdf5d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d877b82cdf5d_2 e = .yes ∧
      e.matter check_d877b82cdf5d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d877b82cdf5d_2 e
example : tests check_d877b82cdf5d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二条（节选）　本条例适用于本州行政区域内酉水河流域水生态环境的保护活动。
地域边界与适用事项比对
-/
def check_7d43e321c21c_2 : Rule :=
  ⟨.area, "本州行政区域内", "酉水河流域水生态环境的保护活动"⟩
theorem rule_7d43e321c21c_2 (e : Evidence) :
    route check_7d43e321c21c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7d43e321c21c_2 e = .yes ∧
      e.matter check_7d43e321c21c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7d43e321c21c_2 e
example : tests check_7d43e321c21c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二条（节选）　本条例适用于本州行政区域内城乡集中式和分散式饮用水水源地保护。
地域边界与适用事项比对
-/
def check_ed6b243ef825_2 : Rule :=
  ⟨.area, "本州行政区域内", "城乡集中式和分散式饮用水水源地保护"⟩
theorem rule_ed6b243ef825_2 (e : Evidence) :
    route check_ed6b243ef825_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ed6b243ef825_2 e = .yes ∧
      e.matter check_ed6b243ef825_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ed6b243ef825_2 e
example : tests check_ed6b243ef825_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
