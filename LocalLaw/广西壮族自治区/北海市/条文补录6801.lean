import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第五条（节选）　县（区）网格化服务管理机构负责本辖区网格化服务管理队伍建设，
分工和事项分别核对
-/
def check_bd1c3c02e585_5 : Rule :=
  ⟨"县（区）网格化服务管理机构", "", .responsible, none, "本辖区网格化服务管理队伍建设"⟩
theorem rule_bd1c3c02e585_5 (e : Evidence) :
    review check_bd1c3c02e585_5 e = .matched ↔ confirmed check_bd1c3c02e585_5 e :=
  matched_iff check_bd1c3c02e585_5 e
example : tests check_bd1c3c02e585_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
