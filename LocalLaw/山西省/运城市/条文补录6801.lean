import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第十六条（节选）　盐湖所在地的县（区）人民政府自然资源主管部门负责盐湖保护范围内地表水资源的保护管理工作。
分工和事项分别核对
-/
def check_4e761cd0c6ec_16 : Rule :=
  ⟨"盐湖所在地的县（区）人民政府自然资源主管部门", "", .responsible, none, "盐湖保护范围内地表水资源的保护管理工作"⟩
theorem rule_4e761cd0c6ec_16 (e : Evidence) :
    review check_4e761cd0c6ec_16 e = .matched ↔ confirmed check_4e761cd0c6ec_16 e :=
  matched_iff check_4e761cd0c6ec_16 e
example : tests check_4e761cd0c6ec_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
