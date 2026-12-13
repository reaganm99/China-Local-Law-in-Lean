import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第五条（节选）　市交通行政主管部门所属的客运交通管理部门负责具体实施本市公共汽车电车客运的日常管理工作，
分工和事项分别核对
-/
def check_ac70a1a9a5c4_5 : Rule :=
  ⟨"市交通行政主管部门所属的客运交通管理部门", "", .responsible, none, "具体实施本市公共汽车电车客运的日常管理工作"⟩
theorem rule_ac70a1a9a5c4_5 (e : Evidence) :
    review check_ac70a1a9a5c4_5 e = .matched ↔ confirmed check_ac70a1a9a5c4_5 e :=
  matched_iff check_ac70a1a9a5c4_5 e
example : tests check_ac70a1a9a5c4_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
