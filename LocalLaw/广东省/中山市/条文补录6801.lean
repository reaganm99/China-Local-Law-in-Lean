import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第九条（节选）　市政务服务数据主管部门负责管理市政务服务平台，
分工和事项分别核对
-/
def check_29b4573f3cc0_9 : Rule :=
  ⟨"市政务服务数据主管部门", "", .responsible, none, "管理市政务服务平台"⟩
theorem rule_29b4573f3cc0_9 (e : Evidence) :
    review check_29b4573f3cc0_9 e = .matched ↔ confirmed check_29b4573f3cc0_9 e :=
  matched_iff check_29b4573f3cc0_9 e
example : tests check_29b4573f3cc0_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第十一条（节选）　市生态环境主管部门负责编制水（环境）功能区划，
分工和事项分别核对
-/
def check_a0789d8a85d8_11 : Rule :=
  ⟨"市生态环境主管部门", "", .responsible, none, "编制水（环境）功能区划"⟩
theorem rule_a0789d8a85d8_11 (e : Evidence) :
    review check_a0789d8a85d8_11 e = .matched ↔ confirmed check_a0789d8a85d8_11 e :=
  matched_iff check_a0789d8a85d8_11 e
example : tests check_a0789d8a85d8_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
