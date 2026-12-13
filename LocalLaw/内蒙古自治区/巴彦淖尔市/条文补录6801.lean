import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第六条（节选）　灌区水利工程管理单位负责分干渠以上的渠道、干沟以上沟道、跨旗县区的分干沟沟道及其建筑物等水利工程的管理保护和维修养护。
分工和事项分别核对
-/
def check_846b11b91c01_6 : Rule :=
  ⟨"灌区水利工程管理单位", "", .responsible, none, "分干渠以上的渠道、干沟以上沟道、跨旗县区的分干沟沟道及其建筑物等水利工程的管理保护和维修养护"⟩
theorem rule_846b11b91c01_6 (e : Evidence) :
    review check_846b11b91c01_6 e = .matched ↔ confirmed check_846b11b91c01_6 e :=
  matched_iff check_846b11b91c01_6 e
example : tests check_846b11b91c01_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
