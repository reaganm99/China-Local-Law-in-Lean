import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三条（节选）　省邮政管理部门负责全省的邮政管理工作；
分工和明示地域核对
-/
def check_e6384622f691_3 : Rule :=
  ⟨"省邮政管理部门", "", .responsible, (some "全省的"), "邮政管理工作"⟩
theorem rule_e6384622f691_3 (e : Evidence) :
    review check_e6384622f691_3 e = .matched ↔ confirmed check_e6384622f691_3 e :=
  matched_iff check_e6384622f691_3 e
example : tests check_e6384622f691_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
