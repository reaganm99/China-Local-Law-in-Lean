import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第十三条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划和拟订立法计划，
分工和事项分别核对
-/
def check_ff8c0b74d175_13 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "", .responsible, none, "编制立法规划和拟订立法计划"⟩
theorem rule_ff8c0b74d175_13 (e : Evidence) :
    review check_ff8c0b74d175_13 e = .matched ↔ confirmed check_ff8c0b74d175_13 e :=
  matched_iff check_ff8c0b74d175_13 e
example : tests check_ff8c0b74d175_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
