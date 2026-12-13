import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第三十六条（节选）　建设单位负责选聘物业服务企业实行前期物业管理，
分工和事项分别核对
-/
def check_a896823fe225_36 : Rule :=
  ⟨"建设单位", "", .responsible, none, "选聘物业服务企业实行前期物业管理"⟩
theorem rule_a896823fe225_36 (e : Evidence) :
    review check_a896823fe225_36 e = .matched ↔ confirmed check_a896823fe225_36 e :=
  matched_iff check_a896823fe225_36 e
example : tests check_a896823fe225_36 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
