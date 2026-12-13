import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第十四条（节选）　自然资源和规划主管部门负责建立和维护中心城区工业用地控制线数据库，
分工和事项分别核对
-/
def check_e2f170ec8502_14 : Rule :=
  ⟨"自然资源和规划主管部门", "", .responsible, none, "建立和维护中心城区工业用地控制线数据库"⟩
theorem rule_e2f170ec8502_14 (e : Evidence) :
    review check_e2f170ec8502_14 e = .matched ↔ confirmed check_e2f170ec8502_14 e :=
  matched_iff check_e2f170ec8502_14 e
example : tests check_e2f170ec8502_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
