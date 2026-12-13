import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第十条（节选）　各级人民政府消防安全委员会负责组织、指导、督促有关部门、行业、单位履行消防安全职责，
分工和事项分别核对
-/
def check_7e20130375a1_10 : Rule :=
  ⟨"各级人民政府消防安全委员会", "", .responsible, none, "组织、指导、督促有关部门、行业、单位履行消防安全职责"⟩
theorem rule_7e20130375a1_10 (e : Evidence) :
    review check_7e20130375a1_10 e = .matched ↔ confirmed check_7e20130375a1_10 e :=
  matched_iff check_7e20130375a1_10 e
example : tests check_7e20130375a1_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
