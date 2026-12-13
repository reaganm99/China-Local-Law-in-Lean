import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第二十条（节选）　城乡规划主管部门依法负责对城市、镇规划区内发生的违法建设行为进行处理。
分工和事项分别核对
-/
def check_fc9e81568cf3_20 : Rule :=
  ⟨"城乡规划主管部门", "依法", .responsible, none, "对城市、镇规划区内发生的违法建设行为进行处理"⟩
theorem rule_fc9e81568cf3_20 (e : Evidence) :
    review check_fc9e81568cf3_20 e = .matched ↔ confirmed check_fc9e81568cf3_20 e :=
  matched_iff check_fc9e81568cf3_20 e
example : tests check_fc9e81568cf3_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
