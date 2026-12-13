import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第八条（节选）　市交通运输主管部门负责治超系统的建设管理工作，
分工和事项分别核对
-/
def check_55ea5c3b1fac_8 : Rule :=
  ⟨"市交通运输主管部门", "", .responsible, none, "治超系统的建设管理工作"⟩
theorem rule_55ea5c3b1fac_8 (e : Evidence) :
    review check_55ea5c3b1fac_8 e = .matched ↔ confirmed check_55ea5c3b1fac_8 e :=
  matched_iff check_55ea5c3b1fac_8 e
example : tests check_55ea5c3b1fac_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
