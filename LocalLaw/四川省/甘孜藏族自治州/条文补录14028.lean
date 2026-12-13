import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二条（节选）　自治州行政区域内的文明行为促进工作及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_dbdef0fec394_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "文明行为促进工作及其相关活动"⟩
theorem rule_dbdef0fec394_2 (e : Evidence) :
    route check_dbdef0fec394_2 e = .matches ↔ e.sameVersion = true ∧ gate check_dbdef0fec394_2 e = .yes ∧
      e.matter check_dbdef0fec394_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_dbdef0fec394_2 e
example : tests check_dbdef0fec394_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二条（节选）　本条例适用于自治州行政区域内饮用水水源的保护及相关管理活动。
地域边界与适用事项比对
-/
def check_723ccc214c44_2 : Rule :=
  ⟨.area, "自治州行政区域内", "饮用水水源的保护及相关管理活动"⟩
theorem rule_723ccc214c44_2 (e : Evidence) :
    route check_723ccc214c44_2 e = .matches ↔ e.sameVersion = true ∧ gate check_723ccc214c44_2 e = .yes ∧
      e.matter check_723ccc214c44_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_723ccc214c44_2 e
example : tests check_723ccc214c44_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
