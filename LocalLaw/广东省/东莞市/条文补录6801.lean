import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第二十条（节选）　市级非物质文化遗产代表性项目的保护单位经市文化主管部门组织五名以上专家评议、公示，
分工和事项分别核对
-/
def check_3dc571c50201_20 : Rule :=
  ⟨"市级非物质文化遗产代表性项目的保护单位经市文化主管部门", "", .organize, none, "五名以上专家评议、公示"⟩
theorem rule_3dc571c50201_20 (e : Evidence) :
    review check_3dc571c50201_20 e = .matched ↔ confirmed check_3dc571c50201_20 e :=
  matched_iff check_3dc571c50201_20 e
example : tests check_3dc571c50201_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
