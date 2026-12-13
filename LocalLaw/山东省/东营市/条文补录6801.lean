import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第十四条（节选）　市人民代表大会常务委员会法制工作机构负责编制地方立法规划和拟定年度立法计划，
分工和事项分别核对
-/
def check_797c8ad1598d_14 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "", .responsible, none, "编制地方立法规划和拟定年度立法计划"⟩
theorem rule_797c8ad1598d_14 (e : Evidence) :
    review check_797c8ad1598d_14 e = .matched ↔ confirmed check_797c8ad1598d_14 e :=
  matched_iff check_797c8ad1598d_14 e
example : tests check_797c8ad1598d_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第六条（节选）　县（区）网格化工作机构负责对本辖区网格化服务管理工作进行督导检查、评估评价，
分工和事项分别核对
-/
def check_cec95c5852a0_6 : Rule :=
  ⟨"县（区）网格化工作机构", "", .responsible, none, "对本辖区网格化服务管理工作进行督导检查、评估评价"⟩
theorem rule_cec95c5852a0_6 (e : Evidence) :
    review check_cec95c5852a0_6 e = .matched ↔ confirmed check_cec95c5852a0_6 e :=
  matched_iff check_cec95c5852a0_6 e
example : tests check_cec95c5852a0_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
