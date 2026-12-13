import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第五十五条（节选）　市人民代表大会常务委员会法制工作机构负责对法规解释的要求进行审查，
分工和事项分别核对
-/
def check_ac889c8e4b5b_55 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "", .responsible, none, "对法规解释的要求进行审查"⟩
theorem rule_ac889c8e4b5b_55 (e : Evidence) :
    review check_ac889c8e4b5b_55 e = .matched ↔ confirmed check_ac889c8e4b5b_55 e :=
  matched_iff check_ac889c8e4b5b_55 e
example : tests check_ac889c8e4b5b_55 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
