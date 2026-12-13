import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第十三条（节选）　常务委员会法制工作机构负责项目征集、汇总、论证，
分工和事项分别核对
-/
def check_10332f7df3b4_13 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "项目征集、汇总、论证"⟩
theorem rule_10332f7df3b4_13 (e : Evidence) :
    review check_10332f7df3b4_13 e = .matched ↔ confirmed check_10332f7df3b4_13 e :=
  matched_iff check_10332f7df3b4_13 e
example : tests check_10332f7df3b4_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
