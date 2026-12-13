import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第十条（节选）　市人民政府组织编制淇河综合规划，
分工和事项分别核对
-/
def check_b57c8a14ed80_10 : Rule :=
  ⟨"市人民政府", "", .organize, none, "编制淇河综合规划"⟩
theorem rule_b57c8a14ed80_10 (e : Evidence) :
    review check_b57c8a14ed80_10 e = .matched ↔ confirmed check_b57c8a14ed80_10 e :=
  matched_iff check_b57c8a14ed80_10 e
example : tests check_b57c8a14ed80_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第五条（节选）　辛村遗址所在地县级人民政府具体负责辛村遗址保护工作。
分工和事项分别核对
-/
def check_1caf5587da9b_5 : Rule :=
  ⟨"辛村遗址所在地县级人民政府", "具体", .responsible, none, "辛村遗址保护工作"⟩
theorem rule_1caf5587da9b_5 (e : Evidence) :
    review check_1caf5587da9b_5 e = .matched ↔ confirmed check_1caf5587da9b_5 e :=
  matched_iff check_1caf5587da9b_5 e
example : tests check_1caf5587da9b_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
