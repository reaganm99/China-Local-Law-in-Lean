import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第十六条（节选）　常务委员会法制工作机构负责立法规划、年度立法计划编制的具体工作，
分工和事项分别核对
-/
def check_a34a827487c2_16 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "立法规划、年度立法计划编制的具体工作"⟩
theorem rule_a34a827487c2_16 (e : Evidence) :
    review check_a34a827487c2_16 e = .matched ↔ confirmed check_a34a827487c2_16 e :=
  matched_iff check_a34a827487c2_16 e
example : tests check_a34a827487c2_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
