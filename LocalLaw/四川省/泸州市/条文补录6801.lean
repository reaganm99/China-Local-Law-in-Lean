import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第十四条（节选）　市人民代表大会常务委员会法制工作机构具体负责立法规划、年度立法计划的编制工作，
分工和事项分别核对
-/
def check_27c17fb32b75_14 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "具体", .responsible, none, "立法规划、年度立法计划的编制工作"⟩
theorem rule_27c17fb32b75_14 (e : Evidence) :
    review check_27c17fb32b75_14 e = .matched ↔ confirmed check_27c17fb32b75_14 e :=
  matched_iff check_27c17fb32b75_14 e
example : tests check_27c17fb32b75_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
