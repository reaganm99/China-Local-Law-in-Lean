import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四十三条（节选）　燃气管理部门负责燃气经营许可证的核发和燃气安全的行业监管，
分工和事项分别核对
-/
def check_c0fb7ef6d5ce_43 : Rule :=
  ⟨"燃气管理部门", "", .responsible, none, "燃气经营许可证的核发和燃气安全的行业监管"⟩
theorem rule_c0fb7ef6d5ce_43 (e : Evidence) :
    review check_c0fb7ef6d5ce_43 e = .matched ↔ confirmed check_c0fb7ef6d5ce_43 e :=
  matched_iff check_c0fb7ef6d5ce_43 e
example : tests check_c0fb7ef6d5ce_43 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
