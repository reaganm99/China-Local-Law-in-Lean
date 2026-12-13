import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第八条（节选）　常务委员会法制工作机构负责编制立法规划项目库和拟订年度立法计划，
分工和事项分别核对
-/
def check_66c67b599b06_8 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "编制立法规划项目库和拟订年度立法计划"⟩
theorem rule_66c67b599b06_8 (e : Evidence) :
    review check_66c67b599b06_8 e = .matched ↔ confirmed check_66c67b599b06_8 e :=
  matched_iff check_66c67b599b06_8 e
example : tests check_66c67b599b06_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
