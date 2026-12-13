import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第十五条（节选）　市人民政府生态环境主管部门组织建设与管理本行政区域内大气环境质量和大气污染源监测网，
分工和事项分别核对
-/
def check_ded606e038a1_15 : Rule :=
  ⟨"市人民政府生态环境主管部门", "", .organize, none, "建设与管理本行政区域内大气环境质量和大气污染源监测网"⟩
theorem rule_ded606e038a1_15 (e : Evidence) :
    review check_ded606e038a1_15 e = .matched ↔ confirmed check_ded606e038a1_15 e :=
  matched_iff check_ded606e038a1_15 e
example : tests check_ded606e038a1_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
