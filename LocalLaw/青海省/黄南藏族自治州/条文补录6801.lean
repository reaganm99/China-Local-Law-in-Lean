import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第十八条（节选）　常务委员会法制工作委员会具体负责立法规划和立法计划的编制工作，
分工和事项分别核对
-/
def check_79f67560119f_18 : Rule :=
  ⟨"常务委员会法制工作委员会", "具体", .responsible, none, "立法规划和立法计划的编制工作"⟩
theorem rule_79f67560119f_18 (e : Evidence) :
    review check_79f67560119f_18 e = .matched ↔ confirmed check_79f67560119f_18 e :=
  matched_iff check_79f67560119f_18 e
example : tests check_79f67560119f_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
