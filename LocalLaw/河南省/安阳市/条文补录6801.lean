import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第十条（节选）　林州市人民政府负责组织编制红旗渠保护规划，
分工和事项分别核对
-/
def check_b7491f1d1ecf_10 : Rule :=
  ⟨"林州市人民政府", "", .responsible, none, "组织编制红旗渠保护规划"⟩
theorem rule_b7491f1d1ecf_10 (e : Evidence) :
    review check_b7491f1d1ecf_10 e = .matched ↔ confirmed check_b7491f1d1ecf_10 e :=
  matched_iff check_b7491f1d1ecf_10 e
example : tests check_b7491f1d1ecf_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
