import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第二条（节选）　本州行政区域内的乡村清洁，适用本条例。
地域边界与适用事项比对
-/
def check_d0d36481cb91_2 : Rule :=
  ⟨.area, "本州行政区域内的", "乡村清洁"⟩
theorem rule_d0d36481cb91_2 (e : Evidence) :
    route check_d0d36481cb91_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d0d36481cb91_2 e = .yes ∧
      e.matter check_d0d36481cb91_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d0d36481cb91_2 e
example : tests check_d0d36481cb91_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二条（节选）　本州行政区域内城乡特色风貌的规划、建设和管理以及相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_0425870c453e_2 : Rule :=
  ⟨.area, "本州行政区域内", "城乡特色风貌的规划、建设和管理以及相关活动"⟩
theorem rule_0425870c453e_2 (e : Evidence) :
    route check_0425870c453e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0425870c453e_2 e = .yes ∧
      e.matter check_0425870c453e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0425870c453e_2 e
example : tests check_0425870c453e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第二条（节选）　本州行政区域内的文明行为促进工作及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_5982e5ac7c04_2 : Rule :=
  ⟨.area, "本州行政区域内的", "文明行为促进工作及其相关活动"⟩
theorem rule_5982e5ac7c04_2 (e : Evidence) :
    route check_5982e5ac7c04_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5982e5ac7c04_2 e = .yes ∧
      e.matter check_5982e5ac7c04_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5982e5ac7c04_2 e
example : tests check_5982e5ac7c04_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
