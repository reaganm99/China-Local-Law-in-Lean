import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第二条（节选）　本条例适用于在本市行政区域内举办大型群众性活动的安全管理。
地域边界与适用事项比对
-/
def check_c0a529df17ad_2 : Rule :=
  ⟨.area, "在本市行政区域内", "举办大型群众性活动的安全管理"⟩
theorem rule_c0a529df17ad_2 (e : Evidence) :
    route check_c0a529df17ad_2 e = .matches ↔ e.sameVersion = true ∧ gate check_c0a529df17ad_2 e = .yes ∧
      e.matter check_c0a529df17ad_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c0a529df17ad_2 e
example : tests check_c0a529df17ad_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第二条（节选）　本条例适用于在本市行政区域内沿海海域、内河通航水域从事航行、停泊、作业以及搜寻救助（以下简称搜救）等与水上交通安全有关的活动。
地域边界与适用事项比对
-/
def check_3c4dcfe661fa_2 : Rule :=
  ⟨.area, "在本市行政区域内", "沿海海域、内河通航水域从事航行、停泊、作业以及搜寻救助（以下简称搜救）等与水上交通安全有关的活动"⟩
theorem rule_3c4dcfe661fa_2 (e : Evidence) :
    route check_3c4dcfe661fa_2 e = .matches ↔ e.sameVersion = true ∧ gate check_3c4dcfe661fa_2 e = .yes ∧
      e.matter check_3c4dcfe661fa_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3c4dcfe661fa_2 e
example : tests check_3c4dcfe661fa_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
