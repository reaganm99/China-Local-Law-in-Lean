import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第十四条（节选）　县(市)区教育行政部门负责幼儿园年度检验工作和动态监管，
分工和事项分别核对
-/
def check_fc7537a5f477_14 : Rule :=
  ⟨"县(市)区教育行政部门", "", .responsible, none, "幼儿园年度检验工作和动态监管"⟩
theorem rule_fc7537a5f477_14 (e : Evidence) :
    review check_fc7537a5f477_14 e = .matched ↔ confirmed check_fc7537a5f477_14 e :=
  matched_iff check_fc7537a5f477_14 e
example : tests check_fc7537a5f477_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
