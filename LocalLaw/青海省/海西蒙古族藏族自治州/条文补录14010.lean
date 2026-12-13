import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十四条（节选）　自治州县级以上人民政府应当组织制定和实施农牧区饮用水安全保障措施，
分工和事项分别核对
-/
def check_03f029b654ac_24 : Rule :=
  ⟨"自治州县级以上人民政府", "应当", .organize, none, "制定和实施农牧区饮用水安全保障措施"⟩
theorem rule_03f029b654ac_24 (e : Evidence) :
    review check_03f029b654ac_24 e = .matched ↔ confirmed check_03f029b654ac_24 e :=
  matched_iff check_03f029b654ac_24 e
example : tests check_03f029b654ac_24 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
