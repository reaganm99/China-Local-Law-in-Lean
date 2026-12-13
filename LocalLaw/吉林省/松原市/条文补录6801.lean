import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文节选
第三条（节选）　各级网信部门负责统筹协调本行政区域内网络文明建设和相关监督管理工作，
分工和事项分别核对
-/
def check_9cefe34b2d1a_3 : Rule :=
  ⟨"各级网信部门", "", .responsible, none, "统筹协调本行政区域内网络文明建设和相关监督管理工作"⟩
theorem rule_9cefe34b2d1a_3 (e : Evidence) :
    review check_9cefe34b2d1a_3 e = .matched ↔ confirmed check_9cefe34b2d1a_3 e :=
  matched_iff check_9cefe34b2d1a_3 e
example : tests check_9cefe34b2d1a_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
