import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第十五条（节选）　常务委员会各工作机构具体负责督促本部门联系的单位、部门承担的五年立法规划、年度立法计划的落实工作。
分工和事项分别核对
-/
def check_33bf3bc0a0e0_15 : Rule :=
  ⟨"常务委员会各工作机构", "具体", .responsible, none, "督促本部门联系的单位、部门承担的五年立法规划、年度立法计划的落实工作"⟩
theorem rule_33bf3bc0a0e0_15 (e : Evidence) :
    review check_33bf3bc0a0e0_15 e = .matched ↔ confirmed check_33bf3bc0a0e0_15 e :=
  matched_iff check_33bf3bc0a0e0_15 e
example : tests check_33bf3bc0a0e0_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
