import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第十条（节选）　市人民代表大会常务委员会工作机构负责编制地方性法规规划和拟定年度地方性法规计划，
分工和事项分别核对
-/
def check_77fa3048e858_10 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", "", .responsible, none, "编制地方性法规规划和拟定年度地方性法规计划"⟩
theorem rule_77fa3048e858_10 (e : Evidence) :
    review check_77fa3048e858_10 e = .matched ↔ confirmed check_77fa3048e858_10 e :=
  matched_iff check_77fa3048e858_10 e
example : tests check_77fa3048e858_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第五十一条（节选）　大数据等部门负责组织拟定有关数字基础设施布局规划，
分工和事项分别核对
-/
def check_2e22afbcfe0a_51 : Rule :=
  ⟨"大数据等部门", "", .responsible, none, "组织拟定有关数字基础设施布局规划"⟩
theorem rule_2e22afbcfe0a_51 (e : Evidence) :
    review check_2e22afbcfe0a_51 e = .matched ↔ confirmed check_2e22afbcfe0a_51 e :=
  matched_iff check_2e22afbcfe0a_51 e
example : tests check_2e22afbcfe0a_51 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
